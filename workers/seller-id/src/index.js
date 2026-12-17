const FIREBASE_JWKS_URL = "https://www.googleapis.com/service_accounts/v1/jwk/securetoken@system.gserviceaccount.com";
const GOOGLE_TOKEN_URL = "https://oauth2.googleapis.com/token";
const FIRESTORE_SCOPE = "https://www.googleapis.com/auth/datastore";
const ALLOWED_ORIGINS = new Set(["https://amole.in", "https://www.amole.in"]);

let jwksCache = null;
let googleTokenCache = null;

class WorkerError extends Error {
  constructor(message, status = 500, code = "") {
    super(message);
    this.name = "WorkerError";
    this.status = status;
    this.code = code;
  }
}

function response(data, status = 200, origin = "") {
  const headers = {
    "content-type": "application/json; charset=utf-8",
    "cache-control": "no-store",
    "x-content-type-options": "nosniff",
  };
  if (ALLOWED_ORIGINS.has(origin)) {
    headers["access-control-allow-origin"] = origin;
    headers.vary = "Origin";
  }
  return new Response(JSON.stringify(data), { status, headers });
}

function decode64url(value) {
  if (typeof value !== "string" || !/^[A-Za-z0-9_-]+$/.test(value)) {
    throw new WorkerError("Invalid Firebase login token.", 401);
  }
  const normalized = value.replace(/-/g, "+").replace(/_/g, "/");
  const padded = normalized.padEnd(normalized.length + ((4 - normalized.length % 4) % 4), "=");
  try {
    const binary = atob(padded);
    return Uint8Array.from(binary, (c) => c.charCodeAt(0));
  } catch (_) {
    throw new WorkerError("Invalid Firebase login token.", 401);
  }
}

function decodePart(value) {
  try {
    return JSON.parse(new TextDecoder().decode(decode64url(value)));
  } catch (error) {
    if (error instanceof WorkerError) throw error;
    throw new WorkerError("Invalid Firebase login token.", 401);
  }
}

function encode64url(bytes) {
  let binary = "";
  for (const byte of bytes) binary += String.fromCharCode(byte);
  return btoa(binary).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/g, "");
}

async function loadFirebaseKeys() {
  const result = await fetch(FIREBASE_JWKS_URL);
  if (!result.ok) throw new WorkerError("Firebase token verification is temporarily unavailable.", 503);
  let data;
  try {
    data = await result.json();
  } catch (_) {
    throw new WorkerError("Firebase token verification is temporarily unavailable.", 503);
  }
  if (!Array.isArray(data.keys)) {
    throw new WorkerError("Firebase token verification is temporarily unavailable.", 503);
  }
  const cache = result.headers.get("cache-control") || "";
  const maxAge = Number((cache.match(/max-age=(\d+)/) || [])[1] || 3600);
  jwksCache = {
    keys: data.keys,
    expiresAt: Date.now() + Math.min(maxAge, 86400) * 1000,
  };
  return jwksCache.keys;
}

async function firebaseKey(kid) {
  let keys;
  if (jwksCache && jwksCache.expiresAt > Date.now()) {
    keys = jwksCache.keys;
  } else {
    keys = await loadFirebaseKeys();
  }

  let key = keys.find((item) => item.kid === kid);
  // Firebase rotates signing keys. Refresh once when a token carries a new kid.
  if (!key) {
    keys = await loadFirebaseKeys();
    key = keys.find((item) => item.kid === kid);
  }
  if (!key) throw new WorkerError("Invalid Firebase login token.", 401);
  return key;
}

async function verifyFirebaseToken(token, projectId) {
  if (typeof token !== "string" || token.length > 16384) {
    throw new WorkerError("Invalid Firebase login token.", 401);
  }
  const parts = token.split(".");
  if (parts.length !== 3) throw new WorkerError("Invalid Firebase login token.", 401);

  const header = decodePart(parts[0]);
  const claims = decodePart(parts[1]);
  if (!header || header.alg !== "RS256" || typeof header.kid !== "string" || !header.kid) {
    throw new WorkerError("Invalid Firebase login token.", 401);
  }

  const key = await crypto.subtle.importKey(
    "jwk",
    await firebaseKey(header.kid),
    { name: "RSASSA-PKCS1-v1_5", hash: "SHA-256" },
    false,
    ["verify"],
  );
  let valid = false;
  try {
    valid = await crypto.subtle.verify(
      "RSASSA-PKCS1-v1_5",
      key,
      decode64url(parts[2]),
      new TextEncoder().encode(parts[0] + "." + parts[1]),
    );
  } catch (_) {
    valid = false;
  }

  const now = Math.floor(Date.now() / 1000);
  if (
    !valid ||
    !claims ||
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
    throw new WorkerError("Invalid or expired Firebase login token.", 401);
  }

  // Phone Auth proves the caller controls this mobile number.
  // This endpoint only permits self-registration of the caller's own Seller
  // profile; it does not grant Admin, Franchise or Channel Partner privileges.
  if (
    typeof claims.phone_number !== "string" ||
    !/^\+[1-9]\d{7,14}$/.test(claims.phone_number)
  ) {
    throw new WorkerError("A verified phone login is required.", 403);
  }
  return claims;
}

function pemToArrayBuffer(pem) {
  if (typeof pem !== "string" || !pem.includes("-----BEGIN PRIVATE KEY-----")) {
    throw new WorkerError("Worker service configuration is unavailable.", 503);
  }
  const normalized = pem.replace(/\\n/g, "\n");
  const body = normalized
    .replace("-----BEGIN PRIVATE KEY-----", "")
    .replace("-----END PRIVATE KEY-----", "")
    .replace(/\s/g, "");
  const standard = body.replace(/-/g, "+").replace(/_/g, "/");
  const padded = standard.padEnd(standard.length + ((4 - standard.length % 4) % 4), "=");
  try {
    const binary = atob(padded);
    const bytes = Uint8Array.from(binary, (c) => c.charCodeAt(0));
    return bytes.buffer;
  } catch (_) {
    throw new WorkerError("Worker service configuration is unavailable.", 503);
  }
}

async function googleAccessToken(env) {
  if (googleTokenCache && googleTokenCache.expiresAt > Date.now() + 60000) {
    return googleTokenCache.token;
  }
  const email = env.GOOGLE_SERVICE_ACCOUNT_EMAIL;
  const privateKey = env.GOOGLE_SERVICE_ACCOUNT_PRIVATE_KEY;
  if (!email || !privateKey) {
    throw new WorkerError("Worker service configuration is unavailable.", 503);
  }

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
  let signingKey;
  try {
    signingKey = await crypto.subtle.importKey(
      "pkcs8",
      pemToArrayBuffer(privateKey),
      { name: "RSASSA-PKCS1-v1_5", hash: "SHA-256" },
      false,
      ["sign"],
    );
  } catch (_) {
    throw new WorkerError("Worker service configuration is invalid.", 503);
  }
  const signature = await crypto.subtle.sign(
    "RSASSA-PKCS1-v1_5",
    signingKey,
    new TextEncoder().encode(unsigned),
  );
  const assertion = unsigned + "." + encode64url(new Uint8Array(signature));
  let result;
  try {
    result = await fetch(GOOGLE_TOKEN_URL, {
      method: "POST",
      headers: { "content-type": "application/x-www-form-urlencoded" },
      body: new URLSearchParams({
        grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer",
        assertion,
      }),
    });
  } catch (_) {
    throw new WorkerError("Google authentication is temporarily unavailable.", 503);
  }
  const data = await result.json().catch(() => ({}));
  if (!result.ok || !data.access_token) {
    throw new WorkerError("Google authentication is temporarily unavailable.", 503);
  }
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
  let result;
  try {
    result = await fetch(url, {
      method: "POST",
      headers: { authorization: "Bearer " + token, "content-type": "application/json" },
      body: JSON.stringify(body),
    });
  } catch (_) {
    throw new WorkerError("Database service is temporarily unavailable.", 503);
  }
  const data = await result.json().catch(() => ({}));
  if (!result.ok) {
    const code = data.error?.status || "";
    const error = new WorkerError("Database request could not be completed.", 503, code);
    error.httpStatus = result.status;
    throw error;
  }
  return data;
}

async function firestoreBatchGet(url, token, body) {
  let result;
  try {
    result = await fetch(url, {
      method: "POST",
      headers: { authorization: "Bearer " + token, "content-type": "application/json" },
      body: JSON.stringify(body),
    });
  } catch (_) {
    throw new WorkerError("Database service is temporarily unavailable.", 503);
  }
  const text = await result.text();
  if (!result.ok) {
    let code = "";
    try {
      code = JSON.parse(text).error?.status || "";
    } catch (_) {}
    const error = new WorkerError("Database read could not be completed.", 503, code);
    error.httpStatus = result.status;
    throw error;
  }
  // Firestore batchGet is a streamed response: one JSON object per line.
  try {
    return text.split(/\r?\n/).map((line) => line.trim()).filter(Boolean).map((line) => JSON.parse(line));
  } catch (_) {
    throw new WorkerError("Database returned an invalid response.", 502);
  }
}

async function rollbackTransaction(base, token, transaction) {
  if (!transaction) return;
  try {
    await fetch(base + ":rollback", {
      method: "POST",
      headers: { authorization: "Bearer " + token, "content-type": "application/json" },
      body: JSON.stringify({ transaction }),
    });
  } catch (_) {
    // Best-effort cleanup. Never expose rollback details to the client.
  }
}

function stringField(doc, name) {
  return doc?.fields?.[name]?.stringValue || "";
}

function integerField(doc, name) {
  const value = doc?.fields?.[name]?.integerValue;
  return value === undefined ? NaN : Number(value);
}

function validateSellerProfile(input) {
  if (!input || typeof input !== "object" || Array.isArray(input)) {
    throw new WorkerError("Seller profile details are required.", 400);
  }
  const fields = {};
  for (const name of ["shopName", "ownerName", "category", "district", "pincode"]) {
    const value = typeof input[name] === "string" ? input[name].trim() : "";
    const max = name === "shopName" || name === "ownerName" ? 120 : 80;
    if (!value || value.length > max) {
      throw new WorkerError("Seller profile details are invalid.", 400);
    }
    fields[name] = value;
  }
  if (!/^\d{6}$/.test(fields.pincode)) {
    throw new WorkerError("Seller pincode must contain six digits.", 400);
  }
  for (const name of ["description", "city"]) {
    const value = typeof input[name] === "string" ? input[name].trim() : "";
    if (value.length > 500) {
      throw new WorkerError("Seller profile details are invalid.", 400);
    }
    fields[name] = value;
  }
  const logoUrl = typeof input.logoUrl === "string" ? input.logoUrl.trim() : "";
  if (logoUrl.length > 2048 || (logoUrl && !/^https:\/\//i.test(logoUrl))) {
    throw new WorkerError("Seller profile details are invalid.", 400);
  }
  fields.logoUrl = logoUrl;
  fields.isPublic = input.isPublic === undefined ? true : input.isPublic;
  if (typeof fields.isPublic !== "boolean") {
    throw new WorkerError("Seller profile details are invalid.", 400);
  }
  return fields;
}

async function allocateSellerId(uid, phone, profileInput, env) {
  if (typeof phone !== "string" || !/^\+[1-9]\d{7,14}$/.test(phone)) {
    throw new WorkerError("A verified phone login is required.", 403);
  }
  const profileInputFields = validateSellerProfile(profileInput);
  const base = firestoreUrl(env);
  const profileName = base + "/sellerProfiles/" + encodeURIComponent(uid);
  const counterName = base + "/counters/sellerPublicId";
  const userName = base + "/users/" + encodeURIComponent(uid);
  const accessToken = await googleAccessToken(env);

  for (let attempt = 0; attempt < 3; attempt += 1) {
    const tx = await firestorePost(base + ":beginTransaction", accessToken, {
      options: { readWrite: {} },
    });
    let committed = false;
    try {
      const items = await firestoreBatchGet(base + ":batchGet", accessToken, {
        documents: [profileName, counterName, userName],
        transaction: tx.transaction,
      });
      const profile = items.find((item) => item.found?.name === profileName)?.found;
      const counter = items.find((item) => item.found?.name === counterName)?.found;
      const user = items.find((item) => item.found?.name === userName)?.found;

      if (user && stringField(user, "role") !== "seller") {
        throw new WorkerError("This account is already registered with another role.", 409);
      }
      if (profile && stringField(profile, "ownerUid") !== uid) {
        throw new WorkerError("Seller profile ownership verification failed.", 403);
      }

      const oldId = stringField(profile, "sellerPublicId");
      if (oldId && !/^AM-SEL-\d{6,}$/.test(oldId)) {
        throw new WorkerError("Existing Seller Public ID needs administrator review.", 409);
      }

      let next = counter ? integerField(counter, "nextNumber") : 1;
      if (!Number.isSafeInteger(next) || next < 1 || !Number.isSafeInteger(next + 1)) {
        throw new WorkerError("Seller ID counter needs administrator review.", 503);
      }
      const publicId = oldId || ("AM-SEL-" + String(next).padStart(6, "0"));
      const now = new Date().toISOString();
      const profileFields = {
        storeId: { stringValue: uid },
        ownerUid: { stringValue: uid },
        shopName: { stringValue: profileInputFields.shopName },
        ownerName: { stringValue: profileInputFields.ownerName },
        category: { stringValue: profileInputFields.category },
        district: { stringValue: profileInputFields.district },
        pincode: { stringValue: profileInputFields.pincode },
        description: { stringValue: profileInputFields.description },
        logoUrl: { stringValue: profileInputFields.logoUrl },
        city: { stringValue: profileInputFields.city },
        isPublic: { booleanValue: profileInputFields.isPublic },
        isActive: { booleanValue: true },
        sellerPublicId: { stringValue: publicId },
        updatedAt: { timestampValue: now },
      };
      const profileMask = Object.keys(profileFields);
      if (!profile) {
        profileFields.createdAt = { timestampValue: now };
        profileMask.push("createdAt");
      }
      if (!oldId) {
        profileFields.publicIdCreatedAt = { timestampValue: now };
        profileMask.push("publicIdCreatedAt");
      }

      const userFields = {
        uid: { stringValue: uid },
        phone: { stringValue: phone },
        role: { stringValue: "seller" },
        updatedAt: { timestampValue: now },
      };
      const userMask = Object.keys(userFields);
      if (!user) {
        userFields.createdAt = { timestampValue: now };
        userMask.push("createdAt");
      }

      const writes = [
        {
          update: { name: profileName, fields: profileFields },
          updateMask: { fieldPaths: profileMask },
          currentDocument: { exists: Boolean(profile) },
        },
        {
          update: { name: userName, fields: userFields },
          updateMask: { fieldPaths: userMask },
          currentDocument: { exists: Boolean(user) },
        },
      ];
      if (!oldId) {
        writes.push({
          update: {
            name: counterName,
            fields: { nextNumber: { integerValue: String(next + 1) } },
          },
          updateMask: { fieldPaths: ["nextNumber"] },
          currentDocument: { exists: Boolean(counter) },
        });
      }

      try {
        await firestorePost(base + ":commit", accessToken, {
          transaction: tx.transaction,
          writes,
        });
        committed = true;
        return publicId;
      } catch (error) {
        if (error.code === "ABORTED" || error.httpStatus === 409) continue;
        throw error;
      }
    } finally {
      if (!committed) await rollbackTransaction(base, accessToken, tx.transaction);
    }
  }
  throw new WorkerError("Seller ID allocation is busy; please retry.", 503);
}

export default {
  async fetch(request, env) {
    const origin = request.headers.get("origin") || "";
    const url = new URL(request.url);

    if (request.method === "OPTIONS") {
      if (!ALLOWED_ORIGINS.has(origin)) return new Response(null, { status: 403 });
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
      if (!env.FIREBASE_PROJECT_ID) {
        throw new WorkerError("Worker service configuration is unavailable.", 503);
      }
      const claims = await verifyFirebaseToken(match[1], env.FIREBASE_PROJECT_ID);
      let profileInput;
      try {
        const bodyText = await request.text();
        if (bodyText.length > 8192) {
          throw new WorkerError("Seller profile details are too large.", 413);
        }
        profileInput = JSON.parse(bodyText);
      } catch (error) {
        if (error instanceof WorkerError) throw error;
        throw new WorkerError("Seller profile details are invalid.", 400);
      }
      const publicId = await allocateSellerId(claims.sub, claims.phone_number, profileInput, env);
      return response({ sellerPublicId: publicId }, 200, origin);
    } catch (error) {
      const status = error instanceof WorkerError ? error.status : 502;
      // Keep internal Google/Firestore errors, tokens and configuration details private.
      return response(
        { error: status === 400 ? "Seller profile details are invalid." :
          status === 401 ? "Firebase login required." :
          status === 403 ? "Seller authorization failed." :
          status === 409 ? "This account is already registered with another role or needs review." :
          status === 413 ? "Seller profile details are too large." :
          "Seller ID service is temporarily unavailable." },
        status,
        origin,
      );
    }
  },
};
