/// <reference lib="WebWorker" />
/// <reference types="@cloudflare/workers-types" />
type Env = { DB: D1Database };

export const onRequestGet: PagesFunction<Env> = async ({ env, request }) => {
  const url = new URL(request.url);
  const id = url.searchParams.get("id");
  if (!id) return Response.json({ error: "Missing year" }, { status: 400 });

  const play = await env.DB.prepare(`
    SELECT id, slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current
    FROM plays WHERE id = ?1
  `).bind(id).first();
  if (!play) return new Response("Not found", { status: 404 });

  const images = await env.DB.prepare(
    `SELECT url, sort_idx FROM play_images WHERE play_id = ?1 ORDER BY sort_idx`
  ).bind(id).all();

  const players = await env.DB.prepare(
    `SELECT name, role_name AS role, sort_idx FROM play_players WHERE play_id = ?1 ORDER BY sort_idx`
  ).bind(id).all();

  const contributors = await env.DB.prepare(
    `SELECT name, role_name AS role, sort_idx FROM play_contributors WHERE play_id = ?1 ORDER BY sort_idx`
  ).bind(id).all();

  const performances = await env.DB.prepare(
    `SELECT id, performance_type, starts_at, info, status FROM performances
     WHERE play_id = ?1 ORDER BY starts_at`
  ).bind(id).all();

  return new Response(JSON.stringify({
    ...play,
    images: images.results,
    players: players.results,
    contributors: contributors.results,
    performances: performances.results
  }), { headers: { "content-type": "application/json" } });
};