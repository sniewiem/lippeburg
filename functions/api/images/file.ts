/// <reference lib="WebWorker" />
/// <reference types="@cloudflare/workers-types" />
type Env = { IMAGES: R2Bucket };

export const onRequestGet: PagesFunction<Env> = async ({ env, request }) => {
  const key = new URL(request.url).searchParams.get("key");
  if (!key) return new Response("missing key", { status: 400 });

  const obj = await env.IMAGES.get(key);
  if (!obj) return new Response("not found", { status: 404 });

  const headers = new Headers();
  // Content-Type, Cache-Control etc. aus R2 übernehmen:
  obj.writeHttpMetadata(headers);
  headers.set("etag", obj.etag);
  headers.set("cache-control", "public, max-age=31536000, immutable");
  headers.set("access-control-allow-origin", "*"); // falls von anderer Origin geladen

  return new Response(obj.body, { headers });
};