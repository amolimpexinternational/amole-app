const FIREBASE_JWKS_URL = "https://www.googleapis.com/service_accounts/v1/jwk/securetoken@system.gserviceaccount.com";
const GOOGLE_TOKEN_URL = "https://oauth2.googleapis.com/token";
const FIRESTORE_SCOPE = "https://www.googleapis.com/auth/datastore";

let jwksCache = null;
let googleTokenCache = null;

function response(data, status = 200, origin = "") {
  const headers = {
    "content-type": "application/json; charset=utf-8",
    "cache-control": "no-store",
    "x-content-type-options": "nosniff",
  };
  if (origin === "https://amole.in" || origin === "https://www.amole.in") {
    headers["access-control-allow-origin"] = origin;
    headers.vary = "Origin";
  }
  return new Response(JSON.stringify(data), { status, headers });
}

function decode64url(value) {
  const normalized = value.replace(/-/g, "+").replace(/_/g, "/");
  const padded = normalized.padEnd(normalized.length + ((4 - normalized.length % 4) % 4), "=");
  const binary = atob(padded);
  return Uint8Array.from(binary, (c) => c.charCodeAt(0));
}

function decodePart(value) {
  return JSON.parse(new TextDecoder().decode(decode64url(value)));
}

function encode64url(bytes) {
  let binary = "";
  for (const byte of bytes) binary += String.fromCharCode(byte);
  return btoa(binary).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/g, "");
}

async function firebaseKey(kid) {
  if (!jwksCache || jwksCache.expiresAt <= Date.now()) {
    const result = await fetch(FIREBASE_JWKS_URL);
    if (!result.ok) throw new Error("Firebase signing keys unavailable.");
    const data = await result.json();
    const cache = result.headers.get("cache-control") || "";
    const maxAge = Number((cache.match(/max-age=(\d+)/) || [])[1] || 3600);
    jwksCache = { keys: data.keys || [], expiresAt: Date.now() + Math.min(maxAge, 86400) * 1000 };
  }
  const key = jwksCache.keys.find((item) => item.kid === kid);
  if (!key) {
    jwksCache = null;
    throw new Error("Unknown Firebase signing key.");
  }
  return key;
}

async function verifyFirebaseToken(token, projectId) {
  const parts = token.split(".");
  if (parts.length !== 3) throw new Error("Invalid Firebase ID token.");
  const header = decodePart(parts[0]);
  const claims = decodePart(parts[1]);
  if (header.alg !== "RS256" || !header.kid) throw new Error("Unsupported token signature.");

  const key = await crypto.subtle.importKey(
    "jwk",
    await firebaseKey(header.kid),
    { name: "RSASSA-PKCS1-v1_5", hash: "SHA-256" },
    false,
    ["verify"],
  );
  const valid = await crypto.subtle.verify(
    "RSASSA-PKCS1-v1_5",
    key,
    decode64url(parts[2]),
    new TextEncoder().encode(parts[0] + "." + parts[1]),
  );
  const now = Math.floor(Date.now() / 1000);
  if (
    !valid ||
    claims.aud !== projectId ||
    claims.iss !== "https://securetoken.google.com/" + projectId ||
    typeof claims.sub !== "string" ||
    !claims.sub ||
    claims.sub.length > 128 ||
    !Number.isFinite(claims.exp) ||
    claims.exp <= now ||
    !Number.isFinite(claims.iat) ||
    claims.iat > now + 60 ||
    !Number.isFinite(claims.auth_time) ||
    claims.auth_time > now + 60
  ) {
    throw new Error("Firebase login verification failed.");
  }

  // Client-editable users/{uid}.role is never trusted for authorization.
  // This claim must be assigned only by a trusted Admin-only process.
  if (claims.role !== "seller") throw new Error("Trusted Seller authorization claim required.");
  return claims;
}

function pemToArrayBuffer(pem) {
  const normalized = pem.replace(/\\n/g, "\n");
  const body = normalized
    .replace("-----BEGIN PRIVATE KEY-----", "")
    .replace("-----END PRIVATE KEY-----", "")
    .replace(/\s/g, "");
  const standard = body.replace(/-/g, "+").replace(/_/g, "/");
  const padded = standard.padEnd(standard.length + ((4 - standard.length % 4) % 4), "=");
  const binary = atob(padded);
  const bytes = Uint8Array.from(binary, (c) => c.charCodeAt(0));
  return bytes.buffer;
}

async function googleAccessToken(env) {
  if (googleTokenCache && googleTokenCache.expiresAt > Date.now() + 60000) {
    return googleTokenCache.token;
  }
  const email = env.GOOGLE_SERVICE_ACCOUNT_EMAIL;
  const privateKey = env.GOOGLE_SERVICE_ACCOUNT_PRIVATE_KEY;
  if (!email || !privateKey) throw new Error("Google service account secrets are not configured.");

  const now = Math.floor(Date.now() / 1000);
  const head = encode64url(new TextEncoder().encode(JSON.stringify({ alg: "RS256", typ: "JWT" })));
  const body = encode64url(new TextEncoder().encode(JSON.stringify({
    iss: email,
    scope: FIRESTORE_SCOPE,
    aud: GOOGLE_TOKEN_URL,
    iat: now,
    exp: now + 3600,
  })));
  const unsigned = head + "." + body;
  const signingKey = await crypto.subtle.importKey(
    "pkcs8",
    pemToArrayBuffer(privateKey),
    { name: "RSASSA-PKCS1-v1_5", hash: "SHA-256" },
    false,
    ["sign"],
  );
  const signature = await crypto.subtle.sign(
    "RSASSA-PKCS1-v1_5",
    signingKey,
    new TextEncoder().encode(unsigned),
  );
  const assertion = unsigned + "." + encode64url(new Uint8Array(signature));
  const result = await fetch(GOOGLE_TOKEN_URL, {
    method: "POST",
    headers: { "content-type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({
      grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer",
      assertion,
    }),
  });
  const data = await result.json();
  if (!result.ok || !data.access_token) throw new Error("Google service account authentication failed.");
  googleTokenCache = {
    token: data.access_token,
    expiresAt: Date.now() + Number(data.expires_in || 3600) * 1000,
  };
  return googleTokenCache.token;
}

function firestoreUrl(env) {
  const project = env.FIREBASE_PROJECT_ID;
  const database = env.FIRESTORE_DATABASE_ID || "(default)";
  return "https://firestore.googleapis.com/v1/projects/" + project +
    "/databases/" + encodeURIComponent(database) + "/documents";
}

async function firestorePost(url, token, body) {
  const result = await fetch(url, {
    method: "POST",
    headers: { authorization: "Bearer " + token, "content-type": "application/json" },
    body: JSON.stringify(body),
  });
  const data = await result.json().catch(() => ({}));
  if (!result.ok) {
    const error = new Error(data.error?.message || "Firestore request failed.");
    error.status = result.status;
    throw error;
  }
  return data;
}

async function firestoreBatchGet(url, token, body) {
  const result = await fetch(url, {
    method: "POST",
    headers: { authorization: "Bearer " + token, "content-type": "application/json" },
    body: JSON.stringify(body),
  });
  const text = await result.text();
  if (!result.ok) {
    let message = "Firestore batch read failed.";
    try {
      message = JSON.parse(text).error?.message || message;
    } catch (_) {}
    const error = new Error(message);
    error.status = result.status;
    throw error;
  }
  // Firestore batchGet is a streamed response: one JSON object per line,
  // not a single JSON array.
  return text.split(/\\r?\\n/).map((line) => line.trim()).filter(Boolean).map((line) => JSON.parse(line));
}

function stringField(doc, name) {
  return doc?.fields?.[name]?.stringValue || "";
}

function integerField(doc, name) {
  const value = doc?.fields?.[name]?.integerValue;
  return value === undefined ? NaN : Number(value);
}

async function allocateSellerId(uid, env) {
  const base = firestoreUrl(env);
  const profileName = base + "/sellerProfiles/" + encodeURIComponent(uid);
  const counterName = base + "/counters/sellerPublicId";
  const accessToken = await googleAccessToken(env);

  for (let attempt = 0; attempt < 3; attempt += 1) {
    const tx = await firestorePost(base + ":beginTransaction", accessToken, {
      options: { readWrite: {} },
    });
    const items = await firestoreBatchGet(base + ":batchGet", accessToken, {
      documents: [profileName, counterName],
      transaction: tx.transaction,
    });
    const profile = items.find((item) => item.found?.name === profileName)?.found;
    const counter = items.find((item) => item.found?.name === counterName)?.found;

    if (!profile) throw new Error("Seller profile must exist before ID allocation.");
    if (stringField(profile, "ownerUid") !== uid) throw new Error("Seller profile ownership check failed.");

    const oldId = stringField(profile, "sellerPublicId");
    if (oldId) {
      if (!/^AM-SEL-\d{6,}$/.test(oldId)) throw new Error("Existing Seller Public ID has invalid format.");
      return oldId;
    }
    if (!counter) throw new Error("Create counters/sellerPublicId with nextNumber=1 before use.");

    const next = integerField(counter, "nextNumber");
    if (!Number.isSafeInteger(next) || next < 1) throw new Error("Seller ID counter is invalid.");
    const publicId = "AM-SEL-" + String(next).padStart(6, "0");

    try {
      await firestorePost(base + ":commit", accessToken, {
        transaction: tx.transaction,
        writes: [
          {
            update: {
              name: counterName,
              fields: { nextNumber: { integerValue: String(next + 1) } },
            },
            updateMask: { fieldPaths: ["nextNumber"] },
          },
          {
            update: {
              name: profileName,
              fields: {
                sellerPublicId: { stringValue: publicId },
                publicIdCreatedAt: { timestampValue: new Date().toISOString() },
              },
            },
            updateMask: { fieldPaths: ["sellerPublicId", "publicIdCreatedAt"] },
          },
        ],
      });
      return publicId;
    } catch (error) {
      if (error.status === 409 || /ABORTED|transaction/i.test(error.message)) continue;
      throw error;
    }
  }
  throw new Error("Seller ID allocation is busy; retry the request.");
}

export default {
  async fetch(request, env) {
    const origin = request.headers.get("origin") || "";
    const url = new URL(request.url);

    if (request.method === "OPTIONS") {
      if (origin !== "https://amole.in" && origin !== "https://www.amole.in") {
        return new Response(null, { status: 403 });
      }
      return new Response(null, {
        status: 204,
        headers: {
          "access-control-allow-origin": origin,
          "access-control-allow-methods": "POST, OPTIONS",
          "access-control-allow-headers": "authorization, content-type",
          "access-control-max-age": "600",
          vary: "Origin",
        },
      });
    }
    if (url.pathname !== "/seller-id" || request.method !== "POST") {
      return response({ error: "Not found." }, 404, origin);
    }

    const match = (request.headers.get("authorization") || "").match(/^Bearer\s+(.+)$/i);
    if (!match) return response({ error: "Firebase login required." }, 401, origin);

    try {
      if (!env.FIREBASE_PROJECT_ID) throw new Error("FIREBASE_PROJECT_ID is not configured.");
      const claims = await verifyFirebaseToken(match[1], env.FIREBASE_PROJECT_ID);
      const publicId = await allocateSellerId(claims.sub, env);
      return response({ sellerPublicId: publicId }, 200, origin);
    } catch (error) {
      const message = error.message || "Seller ID request failed.";
      const status =
        /login verification|authorization claim|ownership check/i.test(message) ? 403 :
        /secrets are not configured|counter document|counter is invalid|profile must exist|FIREBASE_PROJECT_ID/i.test(message) ? 503 : 500;
      return response({ error: message }, status, origin);
    }
  },
};