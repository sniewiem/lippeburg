// src/api.ts
export async function getPlays() {
  const r = await fetch('/api/plays');
  if (!r.ok) {
    return backupPlays;
  }
  return r.json();
}

export async function getPlay(id: number) {
  const r = await fetch(`/api/plays/${id}`);
  if (!r.ok) {
    return backupPlays[0];
  };
  return r.json();
}

export async function getcurrentPlay() {
  const currentYear = new Date().getFullYear();
  const r = await fetch(`/api/plays/by-year?year=${encodeURIComponent(currentYear)}`);
  if (!r.ok) {
    return backupPlays;
  }
  return r.json();
}

export async function listImagesByPrefix(prefix: string) {
  const r2 = await fetch(`/api/images/by-prefix?prefix=${encodeURIComponent(prefix)}`);
  if (!r2.ok) throw new Error('failed');
  return r2.json();
}

export async function listImages(): Promise<string[]> {
  const r2 = await fetch(`/api/images/`);
  if (!r2.ok) throw new Error('failed');
  return r2.json() as Promise<string[]>;
}

export async function getImage(path: string) {
  const r2 = await fetch(`/api/images/file?key=${path}`);
  if (!r2.ok) throw new Error('failed');
  return r2.json();
}









export const backupPlays = [{
      "id": 57,
      "slug": "ein-haschkeks-macht-noch-keinen-sommer-2025",
      "year": 2025,
      "title": "Ein Haschkeks macht noch keinen Sommer",
      "subtitle": "Eine Komödie mit 3 Akten\nvon Jennifer Hülser",
      "sub_subtitle": "dsalöasögs",
      "summary": "Das Neue Stück des Lippeburg Theaters lautet „Ein Haschkeks – macht noch keinen Sommer“. Es ist eine Komödie in drei Akten aus der Feder von Jennifer Hülser. Zum Inhalt kann schon so viel verraten werden:\n\nBernhard und Marion fahren seit vielen Jahren auf „Ihren“ Campingplatz. Marion erzählt ihrer Mutter Carmen gerne von diesem Fünf Sterne-Camping und dass es hier so schön wie an der Côte d`Azur ist. Dies wird zum Problem, als ihre Mutter auf spontanen Besuch kommt. Da heißt es, alles muss stimmen. Wären da nicht Senta, Natascha und Tjark, die neben dem Campingplatz in Form von Wildcampens Zeit in der freien Natur genießen möchten und bei Yoga, Meditation und dem ein oder anderen Haschkeks entspannen wollen. Dies ist Marion natürlich ein Dorn im Auge, denn pünktlich um 15:00 Uhr gibt es jeden Nachmittag Käsekuchen. Bernhard hasst diesen eigentlich und ist auch sonst ziemlich genervt von seiner Frau, hat aber noch keinen Weg gefunden, etwas daran zu ändern. Sebastian Möller-Latuschke, der Platzvorsteher, hingegen schlägt sich mit der Naturschützerin Florentine herum, die vehement dafür sorgen will, dass mit dem Campen Schluss ist. Schließlich gilt es, die seltene Art der Waldameise zu schützen. Und dann geht es rund auf dem friedlichen Campingplatz, zwischen Käsekuchen, Haschkeksen und beißenden Ameisen und dem Wahren von Schein und Sein.\n\nBei diesem Stück wird erstmals Dieter Pottmeier Regie führen. Er kann sich hierbei auf das bewährte Team auf und hinter der Bühne verlassen.\nMit Ingrid Lichtenauer werden die Zuschauer ein neues Gesicht im Team des Lippeburg Theaters zu sehen bekommen. Wer auch einmal in das Theaterfeeling hinein schnuppern möchte kann gerne nach Absprache mit Regina Zimmer jeden Montag und Donnerstag bei den Proben im Bürgerhaus vorbeischauen.",
      "hero_image": null,
      "is_current": 1,
      "players": [
        { "name": "Dieter Pottmeier", "role_name": "Bernhard Ellebrand", "sort_idx": 0 },
        { "name": "Marleen Rösen", "role_name": "Marion Ellebrand", "sort_idx": 1 },
        { "name": "Madeline Förster", "role_name": "Senta Müller", "sort_idx": 2 },
        { "name": "Manuela Puls", "role_name": "Dr. Natascha Kraschnikow", "sort_idx": 3 },
        { "name": "Frank Wolfhagen", "role_name": "Dr. Tjark Sommereisen", "sort_idx": 4 },
        { "name": "Martinus Förster", "role_name": "Sebastian Möller-Latuschke", "sort_idx": 5 },
        { "name": "Monika Schmitz", "role_name": "Carmen von Leierhofen", "sort_idx": 6 },
        { "name": "Svea Puls", "role_name": "Florentine Fuchs", "sort_idx": 7 },
        { "name": "Ingrid Lichtenauer", "role_name": "Inge Erpenteich", "sort_idx": 8 },
        { "name": "Ingrid Lichtenauer", "role_name": "Rosi Meyer", "sort_idx": 9 }
      ],
      "contributors": [
        { "name": "Dieter Pottmeier", "role_name": "Bernhard Ellebrand", "sort_idx": 0 },
        { "name": "Dieter Pottmeier", "role_name": "Regie", "sort_idx": 0 },
        { "name": "Dirk Bertelsmeier, Meinolf Berkemeier, Ferdi Remmert", "role_name": "Bühnenbau", "sort_idx": 0 },
        { "name": "Frank Wolfhagen", "role_name": "Dr. Tjark Sommereisen", "sort_idx": 0 },
        { "name": "Ingrid Lichtenauer", "role_name": "Inge Erpenteich", "sort_idx": 0 },
        { "name": "Ingrid Lichtenauer", "role_name": "Rosi Meyer", "sort_idx": 0 },
        { "name": "Ludger Schalk, Dieter Protte, Regina Zimmer", "role_name": "Organisation", "sort_idx": 0 },
        { "name": "Madeline Förster", "role_name": "Senta Müller", "sort_idx": 0 },
        { "name": "Manuela Puls", "role_name": "Dr. Natascha Kraschnikow", "sort_idx": 0 },
        { "name": "Marleen Roesen", "role_name": "Marion Ellebrand", "sort_idx": 0 },
        { "name": "Martinus Förster", "role_name": "Sebastian Möller-Latuschke", "sort_idx": 0 },
        { "name": "Monika Schmitz", "role_name": "Carmen von Leierhofen", "sort_idx": 0 },
        { "name": "Nina Berkemeier", "role_name": "Souffleuse", "sort_idx": 0 },
        { "name": "Regina Zimmer", "role_name": "Maske", "sort_idx": 0 },
        { "name": "Reinhild Berkemeier", "role_name": "Küche", "sort_idx": 0 },
        { "name": "Svea Puls", "role_name": "Florentine Fuchs", "sort_idx": 0 },
        { "name": "Thomas Bade", "role_name": "Technik", "sort_idx": 0 }
      ],
      "performances": [
        {
          "day": "2025-03-29",
          "label": "Generalprobe",
          "venue": "Bürgerhaus Lippeburg",
          "items": [
            { "starts_at": "2025-03-29 15:30", "kind": "Aufführung", "note": null }
          ]
        },
        {
          "day": "2025-03-30",
          "label": "Premiere",
          "venue": "Bürgerhaus Lippeburg",
          "items": [
            { "starts_at": "2025-03-30 14:30", "kind": "Theaterkaffee", "note": null },
            { "starts_at": "2025-03-30 16:00", "kind": "Aufführung", "note": null }
          ]
        },
        {
          "day": "2025-04-05",
          "label": "1. Aufführung",
          "venue": "Bürgerhaus Lippeburg",
          "items": [
            { "starts_at": "2025-04-05 19:30", "kind": "Aufführung", "note": null }
          ]
        },
        {
          "day": "2025-04-06",
          "label": "2. Aufführung",
          "venue": "Bürgerhaus Lippeburg",
          "items": [
            { "starts_at": "2025-04-06 14:30", "kind": "Theaterkaffee", "note": null },
            { "starts_at": "2025-04-06 16:00", "kind": "Aufführung", "note": null }
          ]
        },
        {
          "day": "2025-04-12",
          "label": "3. Aufführung",
          "venue": "Bürgerhaus Lippeburg",
          "items": [
            { "starts_at": "2025-04-12 19:30", "kind": "Aufführung", "note": null }
          ]
        },
        {
          "day": "2025-04-13",
          "label": "4. Aufführung",
          "venue": "Bürgerhaus Lippeburg",
          "items": [
            { "starts_at": "2025-04-13 14:30", "kind": "Theaterkaffee", "note": null },
            { "starts_at": "2025-04-13 16:00", "kind": "Aufführung", "note": null }
          ]
        }
      ]
    }];