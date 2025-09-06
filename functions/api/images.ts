/// <reference lib="WebWorker" />
/// <reference types="@cloudflare/workers-types" />
type Env = { IMAGES: R2Bucket };

export const onRequestGet: PagesFunction<{ IMAGES: R2Bucket }> = async ({ env, request }) => {

  const options = {
  }

  const res = await env.IMAGES.list(options); // <- list(...)
  const items = res.objects.map(o => o.key);                   // -> keys der Treffer
  return new Response(JSON.stringify(items), { headers: { "content-type": "application/json" } });
};