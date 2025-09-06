/// <reference lib="WebWorker" />
/// <reference types="@cloudflare/workers-types" />
type Env = { DB: D1Database };

export const onRequestGet: PagesFunction<Env> = async ({ env }) => {
  const rows = await env.DB.prepare(`
    SELECT id, slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current
    FROM plays
    ORDER BY is_current DESC, year DESC, id DESC`
  ).all();

  return new Response(JSON.stringify(rows.results), {
    headers: { "content-type": "application/json" }
  });
};