const FIREBASE_JWKS_URL = "https://www.googleapis.com/service_accounts/v1/jwk/securetoken@system.gserviceaccount.com";
const MAX_IMAGE_BYTES = 500 * 1024;
const ALLOWED_SLOTS = new Set(["main", "extra-1", "extra-2", "extra-3", "extra-4"]);

let jwksCache;

class HttpError extends Error {
  constructor(message, status) {
    super(message);
    this.status = status;
  }
}

function json(data, status = 200, extraHeaders = {}) {
  return new Response(JSON.stringify(data), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", "x-content-type-options": "nosniff", ...extraHeaders },
  });
}

function decode64url(value) {
  const normalized = value.replace(/-/g, "+").replace(/_/g, "/");
  const padded = normalized.padEnd(normalized.length + ((4 - normalized.length % 4) % 4), "=");
  return Uint8Array.from(atob(padded), (c) => c.charCodeAt(0));
}

function decodePart(value) {
  try { return JSON.parse(new TextDecoder().decode(decode64url(value))); }
  catch (_) { throw new HttpError("Invalid Firebase token.", 401); }
}

async function getFirebaseKey(kid) {
  if (!jwksCache || jwksCache.expiresAt <= Date.now()) {
    const result = await fetch(FIREBASE_JWKS_URL);
    if (!result.ok) throw new HttpError("Token verification unavailable.", 503);
    const data = await result.json();
    const maxAge = Number((result.headers.get("cache-control") || "").match(/max-age=(\d+)/)?.[1] || 3600);
    jwksCache = { keys: data.keys || [], expiresAt: Date.now() + Math.min(maxAge, 86400) * 1000 };
  }
  let key = jwksCache.keys.find((item) => item.kid === kid);
  if (!key) {
    jwksCache = null;
    const result = await fetch(FIREBASE_JWKS_URL);
    if (!result.ok) throw new HttpError("Token verification unavailable.", 503);
    const data = await result.json();
    const maxAge = Number((result.headers.get("cache-control") || "").match(/max-age=(\d+)/)?.[1] || 3600);
    jwksCache = { keys: data.keys || [], expiresAt: Date.now() + Math.min(maxAge, 86400) * 1000 };
    key = jwksCache.keys.find((item) => item.kid === kid);
  }
  if (!key) throw new HttpError("Invalid Firebase token.", 401);
  return key;
}

async function verifyFirebaseToken(token, projectId) {
  if (!token || token.length > 16384) throw new HttpError("Login required.", 401);
  const parts = token.split(".");
  if (parts.length !== 3) throw new HttpError("Login required.", 401);
  const header = decodePart(parts[0]);
  const claims = decodePart(parts[1]);
  if (header.alg !== "RS256" || !header.kid) throw new HttpError("Invalid Firebase token.", 401);
  const key = await crypto.subtle.importKey("jwk", await getFirebaseKey(header.kid), {
    name: "RSASSA-PKCS1-v1_5", hash: "SHA-256",
  }, false, ["verify"]);
  const valid = await crypto.subtle.verify(
    "RSASSA-PKCS1-v1_5", key, decode64url(parts[2]),
    new TextEncoder().encode(parts[0] + "." + parts[1]),
  );
  const now = Math.floor(Date.now() / 1000);
  if (!valid || claims.aud !== projectId ||
      claims.iss !== "https://securetoken.google.com/" + projectId ||
      typeof claims.sub !== "string" || !claims.sub ||
      !Number.isFinite(claims.exp) || claims.exp <= now ||
      !Number.isFinite(claims.iat) || claims.iat > now + 60 ||
      typeof claims.phone_number !== "string" || !/^\+[1-9]\d{7,14}$/.test(claims.phone_number)) {
    throw new HttpError("Invalid or expired Firebase login.", 401);
  }
  return claims;
}

async function verifyProductOwner(env, uid, productId, firebaseIdToken) {
  if (!/^[A-Za-z0-9_-]{1,150}$/.test(productId)) throw new HttpError("Invalid product ID.", 400);
  const database = encodeURIComponent(env.FIRESTORE_DATABASE_ID || "(default)");
  const url = "https://firestore.googleapis.com/v1/projects/" + env.FIREBASE_PROJECT_ID +
    "/databases/" + database + "/documents/products/" + encodeURIComponent(productId);

  // Use the signed-in Seller's Firebase ID token so Firestore Security Rules
  // enforce document ownership. No service account or Google Cloud IAM key.
  const result = await fetch(url, {
    headers: { authorization: "Bearer " + firebaseIdToken },
  });
  if (result.status === 404) throw new HttpError("Product not found.", 404);
  if (result.status === 401 || result.status === 403) {
    throw new HttpError("You are not allowed to access this product.", 403);
  }
  if (!result.ok) throw new HttpError("Product ownership check unavailable.", 503);
  const doc = await result.json();
  if (doc.fields?.sellerId?.stringValue !== uid) throw new HttpError("You do not own this product.", 403);
}

function validJpeg(bytes) {
  return bytes.length >= 4 && bytes[0] === 0xff && bytes[1] === 0xd8 &&
    bytes[bytes.length - 2] === 0xff && bytes[bytes.length - 1] === 0xd9;
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (request.method === "OPTIONS") {
      return new Response(null, { status: 204, headers: {
        "access-control-allow-origin": "*",
        "access-control-allow-methods": "POST, GET, OPTIONS",
        "access-control-allow-headers": "authorization, content-type",
        "access-control-max-age": "600",
      }});
    }

    if (request.method === "GET" && url.pathname.startsWith("/media/")) {
      const parts = url.pathname.slice("/media/".length).split("/");
      if (parts.length !== 3 || !/^[A-Za-z0-9_-]{1,128}$/.test(parts[0]) ||
          !/^[A-Za-z0-9_-]{1,150}$/.test(parts[1]) || !ALLOWED_SLOTS.has(parts[2].replace(/\.jpg$/, "")) ||
          !parts[2].endsWith(".jpg")) return new Response("Not found", { status: 404 });
      const object = await env.PRODUCT_MEDIA.get("products/" + parts[0] + "/" + parts[1] + "/" + parts[2]);
      if (!object) return new Response("Not found", { status: 404 });
      const headers = new Headers();
      object.writeHttpMetadata(headers);
      headers.set("content-type", "image/jpeg");
      headers.set("cache-control", "public, max-age=31536000, immutable");
      headers.set("x-content-type-options", "nosniff");
      headers.set("access-control-allow-origin", "*");
      headers.set("content-disposition", "inline");
      return new Response(object.body, { headers });
    }

    if (request.method !== "POST" || url.pathname !== "/upload") return json({ error: "Not found." }, 404);
    try {
      if (!env.FIREBASE_PROJECT_ID) throw new HttpError("Worker is not configured.", 503);
      const match = (request.headers.get("authorization") || "").match(/^Bearer\s+(.+)$/i);
      if (!match) throw new HttpError("Firebase login required.", 401);
      const claims = await verifyFirebaseToken(match[1], env.FIREBASE_PROJECT_ID);
      const productId = url.searchParams.get("productId") || "";
      const slot = url.searchParams.get("slot") || "main";
      if (!ALLOWED_SLOTS.has(slot)) throw new HttpError("Invalid image slot.", 400);
      await verifyProductOwner(env, claims.sub, productId, match[1]);

      const contentLength = request.headers.get("content-length");
      const declaredLength = Number(contentLength || 0);
      if (!contentLength || !Number.isSafeInteger(declaredLength) || declaredLength < 1 || declaredLength > MAX_IMAGE_BYTES) {
        throw new HttpError("Image must be between 1 byte and 500 KB.", 413);
      }
      if ((request.headers.get("content-type") || "").split(";")[0].trim().toLowerCase() !== "image/jpeg") {
        throw new HttpError("Only compressed JPEG images are accepted.", 415);
      }
      const bytes = new Uint8Array(await request.arrayBuffer());
      if (bytes.length === 0 || bytes.length > MAX_IMAGE_BYTES) throw new HttpError("Image must be between 1 byte and 500 KB.", 413);
      if (!validJpeg(bytes)) throw new HttpError("Invalid JPEG image.", 415);

      const key = "products/" + claims.sub + "/" + productId + "/" + slot + ".jpg";
      await env.PRODUCT_MEDIA.put(key, bytes, {
        httpMetadata: { contentType: "image/jpeg", cacheControl: "public, max-age=31536000, immutable" },
        customMetadata: { ownerUid: claims.sub, productId, slot },
      });
      return json({ imageUrl: url.origin + "/media/" + claims.sub + "/" + productId + "/" + slot + ".jpg", slot });
    } catch (error) {
      const status = error instanceof HttpError ? error.status : 502;
      return json({ error: status >= 500 ? "Product image service is temporarily unavailable." : error.message }, status);
    }
  },
};
