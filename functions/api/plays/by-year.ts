// functions/api/plays/by-year.ts
type Env = { DB: D1Database };

export const onRequestGet: PagesFunction<Env> = async ({ request, env }) => {
  try {
    const url = new URL(request.url);
    const yearParam = url.searchParams.get("year");
    if (!yearParam) return Response.json({ error: "Missing year" }, { status: 400 });

    const year = Number(yearParam);
    if (!Number.isFinite(year)) {
      return Response.json({ error: "Invalid year" }, { status: 400 });
    }

    const play = await env.DB
      .prepare(`SELECT id, slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current
                FROM plays WHERE year = ? LIMIT 1`)
      .bind(year)
      .first();

    if (!play) return Response.json({ error: "Not found" }, { status: 404 });

    const players = await env.DB
      .prepare(`SELECT name, role_name, sort_idx
                FROM play_players WHERE play_id = ? ORDER BY sort_idx, name`)
      .bind(play.id)
      .all();

    const contributors = await env.DB
      .prepare(`SELECT name, role_name, sort_idx
                FROM play_contributors WHERE play_id = ? ORDER BY sort_idx, name`)
      .bind(play.id)
      .all();

    const { results } = await env.DB.prepare(`
      SELECT
        d.day,
        d.label,
        d.venue,
        COALESCE(
          (
            SELECT json_group_array(
                    json_object(
                      'starts_at', s.starts_at,
                      'kind',      s.kind,
                      'note',      s.note
                    )
                  )
            FROM performance_slots s
            WHERE s.day_id = d.id
            ORDER BY s.starts_at
          ),
          '[]'
        ) AS items_json
      FROM performance_days d
      WHERE d.play_id = ?1
      ORDER BY d.sort_order, d.day
    `).bind(play.id).all();

    // in das gewünschte Shape bringen
    const days = results.map((r: any) => ({
      day:   r.day,
      label: r.label,
      venue: r.venue,
      items: JSON.parse(r.items_json)  // [{starts_at, kind, note}, ...]
    }));


    return Response.json({
      ...play,
      players: players.results ?? [],
      contributors: contributors.results ?? [],
      performances: days ?? []
    });
  } catch (err) {
    console.error("by-year failed", err);
    return new Response("Internal Error", { status: 500 });
  }
};