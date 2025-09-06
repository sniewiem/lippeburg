/// <reference lib="WebWorker" />
/// <reference types="@cloudflare/workers-types" />
type Env = { DB: D1Database };

export const onRequestGet: PagesFunction<Env> = async ({ env }) => {
  const nowIso = new Date().toISOString();
  const rows = await env.DB.prepare(`
    SELECT p.id AS performance_id, p.play_id, p.performance_type, p.starts_at, p.info,
           pl.title, pl.slug, pl.hero_image
    FROM performances p
    JOIN plays pl ON pl.id = p.play_id
    WHERE p.starts_at >= ?1 AND p.status = 'scheduled'
    ORDER BY p.starts_at
    LIMIT 20
  `).bind(nowIso).all();

  return new Response(JSON.stringify(rows.results), {
    headers: { 'content-type': 'application/json' }
  });
};
