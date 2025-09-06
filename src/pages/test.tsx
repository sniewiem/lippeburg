import { useEffect, useMemo, useState } from "react";
import { getcurrentPlay, getPlays, listImages } from "../api";

function splitKey(key: string) {
  const idx = key.indexOf("/");
  return idx === -1 ? [key, ""] : [key.slice(0, idx), key.slice(idx + 1)];
}

function keyToPublicUrl(key: string) {
  // encode Ordner + Datei separat, damit Sonderzeichen/Leerzeichen sicher sind
  const [folder, file] = splitKey(key);
  console.log({ folder, file });
  return `/api/images/file?key=${encodeURIComponent(folder)}/${encodeURIComponent(file)}`;
}

function normalizeTitle(s: string) {
  return s
    .toLowerCase()
    .normalize("NFKD")               // Umlaute/Diakritika robust
    .replace(/[‐-–—]/g, "-")         // Bindestrich-Varianten angleichen
    .replace(/\s+/g, " ")            // Mehrfachspaces -> ein Space
    .trim();
}

export default function Test() {
  const [otherPlays, setOtherPlays] = useState<any[]>([]);
  const [currentPlay, setCurrentPlay] = useState<any>(null);
  const [imageKeys, setImageKeys] = useState<string[]>([]); // ["Ordner/Datei.jpg", ...]

  // 1) Bilder einmalig holen
  useEffect(() => {
    (async () => {
      const [plays, curr, keys] = await Promise.all([
        getPlays(),
        getcurrentPlay(),
        listImages(), // liefert Array von Keys: "Ordner/Datei.jpg"
      ]);
      setOtherPlays(plays.filter((p: any) => !p.is_current));
      setCurrentPlay(curr);
      setImageKeys(keys);
    })().catch(err => console.error(err));
  }, []);

  // 2) Bilder nach Ordner gruppieren
  const imagesByFolder = useMemo(() => {
    const map: Record<string, string[]> = {};
    for (const key of imageKeys) {
      const [folder] = splitKey(key);
      (map[folder] ??= []).push(key);
    }
    return map;
  }, [imageKeys]);


  return (
    <div>
      <h1>{currentPlay?.title ?? "…"}</h1>

      {/* Slider o.ä. */}
      <div style={{ display: "flex", gap: 12, overflowX: "auto" }}>
        
      </div>

      {/* Beispiel: andere Stücke mit jeweils erstem Bild als Cover */}
      <section style={{ marginTop: 24 }}>
        {otherPlays.map((p) => {
          const folder = Object.keys(imagesByFolder).find(
            f => normalizeTitle(f) === normalizeTitle(p.title)
          );
          const coverKey = folder ? imagesByFolder[folder][0] : undefined;
          const coverUrl = coverKey ? keyToPublicUrl(coverKey) : undefined;
          return (
            <article key={p.id} style={{ marginBottom: 16 }}>
              <h3>{p.title}</h3>
              {coverUrl && (
                <img
                  src={coverUrl}
                  alt={`${p.title} – Cover`}
                  style={{ height: 100, borderRadius: 8 }}
                  loading="lazy"
                />
              )}
            </article>
          );
        })}
      </section>
    </div>
  );
}