-- Basis: Stücke ("plays")
CREATE TABLE IF NOT EXISTS plays (
  id            INTEGER PRIMARY KEY AUTOINCREMENT,
  slug          TEXT UNIQUE,                 
  year          INTEGER NOT NULL,
  title         TEXT NOT NULL,
  subtitle      TEXT,
  sub_subtitle  TEXT,
  summary       TEXT,
  hero_image    TEXT, 
  is_current    INTEGER NOT NULL DEFAULT 0,
  created_at    TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at    TEXT NOT NULL DEFAULT (datetime('now'))
);

-- Mitwirkende auf der Bühne (Schauspieler:innen)
CREATE TABLE IF NOT EXISTS play_players (
  id        INTEGER PRIMARY KEY AUTOINCREMENT,
  play_id   INTEGER NOT NULL REFERENCES plays(id) ON DELETE CASCADE,
  name      TEXT NOT NULL,
  role_name TEXT NOT NULL,
  sort_idx  INTEGER NOT NULL DEFAULT 0
);

-- Mitwirkende hinter der Bühne (Regie, Kostüm, …)
CREATE TABLE IF NOT EXISTS play_contributors (
  id        INTEGER PRIMARY KEY AUTOINCREMENT,
  play_id   INTEGER NOT NULL REFERENCES plays(id) ON DELETE CASCADE,
  name      TEXT NOT NULL,
  role_name TEXT NOT NULL,
  sort_idx  INTEGER NOT NULL DEFAULT 0
);

-- Spielorte (optional; gut für Sitzplätze später)
CREATE TABLE IF NOT EXISTS venues (
  id         INTEGER PRIMARY KEY AUTOINCREMENT,
  name       TEXT NOT NULL,
  address    TEXT,
  capacity   INTEGER,         
  seatmap_id INTEGER 
);

-- Einzelne Vorstellungs-Termine (immer 1 Startzeit = 1 Zeile)
CREATE TABLE IF NOT EXISTS performances (
  id                INTEGER PRIMARY KEY AUTOINCREMENT,
  play_id           INTEGER NOT NULL REFERENCES plays(id) ON DELETE CASCADE,
  venue_id          INTEGER REFERENCES venues(id),
  performance_type  TEXT, 
  starts_at         TEXT NOT NULL,
  info              TEXT,
  status            TEXT DEFAULT 'scheduled',
  created_at        TEXT NOT NULL DEFAULT (datetime('now'))
);

-- Indexe für gängige Abfragen
CREATE INDEX IF NOT EXISTS idx_plays_is_current ON plays(is_current);
CREATE INDEX IF NOT EXISTS idx_performances_play ON performances(play_id);
CREATE INDEX IF NOT EXISTS idx_performances_starts_at ON performances(starts_at);


CREATE TABLE IF NOT EXISTS guestbook_entries (
  id          INTEGER PRIMARY KEY AUTOINCREMENT,
  play_id     INTEGER REFERENCES plays(id), 
  name        TEXT,
  message     TEXT NOT NULL,
  created_at  TEXT NOT NULL DEFAULT (datetime('now')),
  approved    INTEGER NOT NULL DEFAULT 0
);

CREATE INDEX IF NOT EXISTS idx_guestbook_play ON guestbook_entries(play_id);


CREATE TABLE IF NOT EXISTS seatmaps (
  id        INTEGER PRIMARY KEY AUTOINCREMENT,
  venue_id  INTEGER REFERENCES venues(id),
  name      TEXT NOT NULL,
  schema    TEXT
);

CREATE TABLE IF NOT EXISTS performance_seats (
  id             INTEGER PRIMARY KEY AUTOINCREMENT,
  performance_id INTEGER NOT NULL REFERENCES performances(id) ON DELETE CASCADE,
  seat_label     TEXT NOT NULL,
  status         TEXT NOT NULL DEFAULT 'free', 
  price_cents    INTEGER
);

CREATE UNIQUE INDEX IF NOT EXISTS ux_perf_seat ON performance_seats(performance_id, seat_label);
