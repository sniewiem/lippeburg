-- Import for D1 (remote execute friendly): no BEGIN/COMMIT/PRAGMA
-- Idempotent: plays via INSERT OR IGNORE; players/crew guarded by NOT EXISTS

INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024', 2024, 'Männergrippe – Lebst du noch oder stirbst du schon', 'Eine Komödie in drei Akten
von Jennifer Hülser', 'Dreiakter von Jennifer Hülser', 'Anna und Alexander sind glücklich verheiratet und freuen sich auf das Wochenende. Anna trifft nach vielen Jahren endlich auf ihre beste Freundin Isabell aus Kindheitstagen und möchte mit ihr ein paar entspannte Tage verbringen und in alten Erinnerungen schwelgen. Alexander hingegen hat sich mit seinen Kumpels Torben und Ingo zum Angeln verabredet – Männerwochenende Deluxe sozusagen. Doch dann erwischt Alexander die schwere Form der Männergrippe und es bleibt ihm nichts anderes übrig, als sich auf das heimische Sofa zu schleppen und zu leiden. Natürlich stehen ihm seine Kumpels dabei mit sämtlichem Verständnis und Rat und Tat zur Seite – schließlich ist mit dieser Krankheit nicht zu spaßen. Schnell wird die Mama beauftragt Hühnersuppe zu kochen und der Hausarzt der Familie konsultiert. Anna ist bereits der Verzweiflung nah, ob ihres dahinscheidenden Ehemanns. Wollte sie doch nur ein schönes Wochenende mit ihrer Freundin verbringen, als das Bestattungsteam des Instituts „Klappe zu“ auftaucht, um Details der bevorstehenden Beerdigung zu besprechen. Alexander, mittlerweile völlig panisch, bereitet sich auf seine letzten Stunden vor. Da wird dann kurzerhand von den Kumpels das Angeln ins Wohnzimmer verlegt und der Alkohol muss natürlich auch in Strömen fließen. Anna hingegen fragt sich, warum plötzlich eine ganze Garde am Ableben ihres Mannes interessiert ist, oder betrügt dieser sie etwa? Mal ganz davon abgesehen, dass die Männer es geschafft haben, ihr Haus in eine einzige Müllhalde zu verwandeln und ihre Schwiegermutter sie mit Vorwürfen bombardiert, fragt man sich irgendwann: Lebst du noch oder stirbst du schon?!', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Puls', 'Anna Humbold', 0 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Puls' AND pp.role_name = 'Anna Humbold' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Pottmeier', 'Alexander Humbold', 1 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Pottmeier' AND pp.role_name = 'Alexander Humbold' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Isabell Kaiser', 2 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Isabell Kaiser' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Frank Wolfhagen', 'Torben Steiner', 3 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Frank Wolfhagen' AND pp.role_name = 'Torben Steiner' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Martinus Förster', 'Ingo Huder', 4 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Martinus Förster' AND pp.role_name = 'Ingo Huder' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Schmitz', 'Gertrud Humbold', 5 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Schmitz' AND pp.role_name = 'Gertrud Humbold' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marleen Rösen', 'Edeltraud Klopfenstiel', 6 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marleen Rösen' AND pp.role_name = 'Edeltraud Klopfenstiel' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Madeline Förster', 'Fr. Dr. Brinkmann', 7 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Madeline Förster' AND pp.role_name = 'Fr. Dr. Brinkmann' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Svea Puls', 'Hannelore Friedrich', 8 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Svea Puls' AND pp.role_name = 'Hannelore Friedrich' AND pp.sort_idx = 8);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Eva', 9 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Stressler' AND pp.role_name = 'Eva' AND pp.sort_idx = 9);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dirk Bertelsmeier', 'Bühnenbau', 0 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dirk Bertelsmeier' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Meinolf Berkemeier', 'Bühnenbau', 1 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Meinolf Berkemeier' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ferdi Remmert', 'Bühnenbau', 2 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ferdi Remmert' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Reinhild Berkemeier', 'Küche', 3 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Reinhild Berkemeier' AND c.role_name = 'Küche' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Thomas Bade', 'Technik', 4 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Thomas Bade' AND c.role_name = 'Technik' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Regie / Maske', 5 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Regie / Maske' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Jonas Schalk', 'Organisation', 6 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Jonas Schalk' AND c.role_name = 'Organisation' AND c.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Organisation', 7 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ludger Schalk' AND c.role_name = 'Organisation' AND c.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Protte', 'Organisation', 8 FROM plays p WHERE p.slug='maennergrippe-lebst-du-noch-oder-stirbst-du-schon-2024' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dieter Protte' AND c.role_name = 'Organisation' AND c.sort_idx = 8);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('modenschau-im-ochsenstall-2023', 2023, 'Modenschau im Ochsenstall', 'Eine Komödie in drei Akten
von Jonas Jetten', 'Modenschau im Ochsenstall', 'Aus einer angeblichen Halbschwester werden gleich drei potenzielle Kandidatinnen und ein Pleitegeier kreist über dem Hartmann`schen Hof: In der Premiere des neuen Stücks „Modenschau im Ochsenstall“ des Lippeburgtheaters Boke geht es hoch her.
Aufgrund eines Virus musste die Modenschau mehrfach abgesagt werden, doch nun kann es endlich losgehen, auch wenn man es als Bauer nicht leicht hat, so begrüßte Pastor Martin Göke die Gäste der sehr gut besuchten Premiere zum neuen Stück.
Das Ensemble bot unter der Regie von Regina Zimmer ein kurzweiliges Theatervergnügen mit viel Wortwitz und kuriosen Wendungen. Dabei überzeugten die Darsteller auf ganzer Linie. Vor allem Frank Wolfhagen als Bauer Paul Hartmann verkörperte die Titelrolle überzeugend. Vom Publikum gab es Szenenapplaus für immer wieder gut gesetzte Pointen. Etwa als Mathilde Hartmann ( Manuela Stressler ) ihren Göttergatten fragt, ob ihm denn gar nichts an ihr auffalle. Immerhin habe sie doch fünf Kilo abgenommen. Ihr Ehemann Paul entgegnet „Fällt es etwa beim Telefonbuch auf, wenn eine Seite fehlt? „
Die Bühne im Bürgerhaus verwandelte sich in einen urigen Innenhof eines alten Fachwerkbauernhofs, auf dem so manche schräge Gestalt unterwegs ist. So beispielsweise die drei Dorftratschen Klementine Dreist ( Monika Schmitz ) Sophia Meier ( Manuela Puls ) und Gerta Ungestüm ( Marlies Köthenbürger ). Sie befinden sich im unentwegten Wettlauf um das verrückteste Gerücht. Kein Gerücht ist die drohende Pleite für den Hartmann`schen Hof. Was musstest du auch all die Tiere anschaffen, die fressen dir die Haare vom Kopf, sind aber zu nichts nutze, wäscht Mathilde ihrem Mann den Kopf und zählt Warzenschweine, Dromedare, Kühe, Igel, Kaninchen und die jüngste Errungenschaft, den Ochsen Bruno auf. Mit Bruno wollte ich eine neue Zucht aufbauen, aber der interessiert sich nicht für die Kühe, der ist schwul, sagt Paul und setzt seine ganze Hoffnung in sein jüngstes Gemälde. Doch auch hier hat Ochse Paul ihm im wahrsten Sinne des Wortes einen Strich durch die Rechnung beziehungsweise das Bild gemacht. Er hat mit seiner Zunge die Farben verwischt.
Durch ganz unauffälliges Lauschen erfährt Klementine von den Problemen auf dem Hof, und sie überkommt ein plötzliches Mitteilungsbedürfnis. Ich interessiere mich halt für meine Mitmenschen. Aber im übrigen seid ihr doch genauso verschwiegen wie ich ?, trifft sich das tratschende Dreigestirn auf dem Hartmann´schen Hof. Um eine Lösung bemüht, hat Pauls Freund Franz ( Dieter Pottmeier ) die scheinbar rettende Idee: Eine Modenschau im Ochsenstall. Die Situation spitzt sich allerdings zu, als Dr. Braun ( Klaus Heimchen ) die Bühne betritt. Dummerweise heißt auch er Bruno mit Vornamen, was zu reichlich Verwechslungen mit seinem tierischen Namensvetter führt.
Auch die Modenschau muss so manche Klippe umschiffen, vor allem als nämlich die Models absagen. Müssen Paul und Franz etwa selber als Models herhalten und wie geht die Geschichte um Pauls Halbschwester aus, von der zufällig aus einem in einem Karton aufgetauchten Schreiben erfährt? Natürlich ist die potenzielle Halbschwester schnell Dorfgespräch. Ebenso schnell bringen sich die drei Tratschtanten in die Startposition und bewerben sich mit mehr oder weniger guten Argumenten um den Job der Halbschwester.
Die Irrungen und Wirrungen der Komödie „Modenschau im Ochsenstall“ von Jonas Jetten sind absolut sehenswert und sorgen für gut zweieinhalb Stunden Theatervergnügen.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Frank Wolfhagen', 'Paul Hartmann', 0 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Frank Wolfhagen' AND pp.role_name = 'Paul Hartmann' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Mathilde Hartmann', 1 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Stressler' AND pp.role_name = 'Mathilde Hartmann' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Pottmeier', 'Franz Stolz', 2 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Pottmeier' AND pp.role_name = 'Franz Stolz' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Madeline Förster', 'Wilma Stolz', 3 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Madeline Förster' AND pp.role_name = 'Wilma Stolz' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Schmitz', 'Klementine Dreist', 4 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Schmitz' AND pp.role_name = 'Klementine Dreist' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Puls', 'Sophia Meier', 5 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Puls' AND pp.role_name = 'Sophia Meier' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Gerta Ungestüm', 6 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Gerta Ungestüm' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Klaus Heimchen', 'Dr. Bruno Braun', 7 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Klaus Heimchen' AND pp.role_name = 'Dr. Bruno Braun' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Svea Puls', 'Lotte Esser', 8 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Svea Puls' AND pp.role_name = 'Lotte Esser' AND pp.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Regie', 0 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Marleen Rösen', 'Souffleuse', 1 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Marleen Rösen' AND c.role_name = 'Souffleuse' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Agnes Protte', 'Requisiten', 2 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Agnes Protte' AND c.role_name = 'Requisiten' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Maske', 3 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Maske' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Meinolf Berkemeier', 'Bühnenbau', 4 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Meinolf Berkemeier' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dirk Bertelsmeier', 'Bühnenbau', 5 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dirk Bertelsmeier' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ferdi Remmert', 'Bühnenbau', 6 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ferdi Remmert' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Georg Lütkewitte', 'Technik', 7 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Georg Lütkewitte' AND c.role_name = 'Technik' AND c.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Organisation', 8 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ludger Schalk' AND c.role_name = 'Organisation' AND c.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Protte', 'Organisation', 9 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dieter Protte' AND c.role_name = 'Organisation' AND c.sort_idx = 9);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Organisation', 10 FROM plays p WHERE p.slug='modenschau-im-ochsenstall-2023' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Organisation' AND c.sort_idx = 10);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('liebeslust-und-wasserschaden-2019', 2019, 'Liebeslust und Wasserschaden', 'Eine Beziehungskomödie in drei Akten
von Hans Schimmel', 'Liebeslust und Wasserschaden', 'Über nahezu ausverkaufte Aufführungen konnte sich das Ensemble des Lippeburgtheaters Boke freuen. Im Mittelpunkt des Dreiakters standen die beiden besten Freunde Siegfried ( Dieter Pottmeier ) und Kalle ( Martinus Förster ). Die beiden Putz- und Ordnungsfanatiker mussten sich mit Baustellenstaub, merkwürdigen Frauenzimmern und faulenzenden Handwerkern herumschlagen. »Ich habe mein Outfit verändert, ich bin jetzt ganz alternativ und verwegen« stattete Kalle seinem Freund Siegfried einen Besuch ab. »Ich bin halbnackt aus dem Haus gegangen. Ich habe meine Fliege heute weggelassen«, sorgte Kalle für so manchen Lacher im Publikum.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Pottmeier', 'Siegfried Klein', 0 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Pottmeier' AND pp.role_name = 'Siegfried Klein' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Rita Klein', 1 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Rita Klein' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Martinus Förster', 'Karl-Heinz ( Kalle ) Kurz', 2 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Martinus Förster' AND pp.role_name = 'Karl-Heinz ( Kalle ) Kurz' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Katrin Niedlich', 3 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Stressler' AND pp.role_name = 'Katrin Niedlich' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Frank Wolfhagen', 'Peter Krumm', 4 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Frank Wolfhagen' AND pp.role_name = 'Peter Krumm' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michael Helling', 'Winfreid Schief', 5 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michael Helling' AND pp.role_name = 'Winfreid Schief' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Puls', 'Mechthild Schreck', 6 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Puls' AND pp.role_name = 'Mechthild Schreck' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michaela Corneli', 'Susi Schraube', 7 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michaela Corneli' AND pp.role_name = 'Susi Schraube' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Schmitz', 'Maria Schmitzke', 8 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Schmitz' AND pp.role_name = 'Maria Schmitzke' AND pp.sort_idx = 8);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Madeleine Förster', 'Postbotin', 9 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Madeleine Förster' AND pp.role_name = 'Postbotin' AND pp.sort_idx = 9);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Regie', 0 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Maria Jungmann', 'Souffleuse', 1 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Maria Jungmann' AND c.role_name = 'Souffleuse' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Katharina Schmidt', 'Souffleuse', 2 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Katharina Schmidt' AND c.role_name = 'Souffleuse' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Maske', 3 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Maske' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Agnes Protte', 'Requisiten', 4 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Agnes Protte' AND c.role_name = 'Requisiten' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Meinolf Berkemeier', 'Bühnenbau', 5 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Meinolf Berkemeier' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dirk Bertelsmeier', 'Bühnenbau', 6 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dirk Bertelsmeier' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ferdi Remmert', 'Bühnenbau', 7 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ferdi Remmert' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Georg Lütkewitte', 'Technik', 8 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Georg Lütkewitte' AND c.role_name = 'Technik' AND c.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Organisation', 9 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ludger Schalk' AND c.role_name = 'Organisation' AND c.sort_idx = 9);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Organisation', 10 FROM plays p WHERE p.slug='liebeslust-und-wasserschaden-2019' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Organisation' AND c.sort_idx = 10);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('seniorenrennen-2018', 2018, 'Seniorenrennen', 'Auf und hinter der Bühne', 'Seniorenrennen', '„Seniorenrennen“ hieß die Komödie mit der die Laienspielgruppe des Lippeburg Theaters Boke den Zuschauern vergnügliche Stunden bereitet hat. Besonders begehrt waren die Karten für die Sonntagnachmittage, an denen auch Kaffee und Kuchen gereicht wurde. Zur Premiere hob sich der Vorhang im Bürgerhaus am Samstag 10. März um 19.30 Uhr. Weitere Aufführungen folgten an den Samstagen 17. und 24 März sowie an den Sonntagen 11. und 18. März.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Pottmeier', 'Werner Ziegler', 0 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Pottmeier' AND pp.role_name = 'Werner Ziegler' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Schmitz', 'Gudrun Ziegler', 1 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Schmitz' AND pp.role_name = 'Gudrun Ziegler' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Ursula Schneck', 2 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Ursula Schneck' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Eleonore Ginter', 3 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Stressler' AND pp.role_name = 'Eleonore Ginter' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Martinus Förster', 'Horst Hahn', 4 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Martinus Förster' AND pp.role_name = 'Horst Hahn' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Mathieu Kößmeier', 'Tom', 5 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Mathieu Kößmeier' AND pp.role_name = 'Tom' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Alina Ottensmeier', 'Anneliese Huth', 6 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Alina Ottensmeier' AND pp.role_name = 'Anneliese Huth' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Madeline Förster', 'Gisela', 7 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Madeline Förster' AND pp.role_name = 'Gisela' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Puls', 'Zeitungsverkäuferin', 8 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Puls' AND pp.role_name = 'Zeitungsverkäuferin' AND pp.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Regie', 0 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Maria Jungmann', 'Souffleuse', 1 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Maria Jungmann' AND c.role_name = 'Souffleuse' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Katharina Schmid', 'Souffleuse', 2 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Katharina Schmid' AND c.role_name = 'Souffleuse' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Maske', 3 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Maske' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Meinolf Berkemeier', 'Bühnenbau', 4 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Meinolf Berkemeier' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dirk Bertelsmeier', 'Bühnenbau', 5 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dirk Bertelsmeier' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ferdi Remmert', 'Bühnenbau', 6 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ferdi Remmert' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Georg Lütkewitte', 'Technik', 7 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Georg Lütkewitte' AND c.role_name = 'Technik' AND c.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Agnes Protte', 'Requisiten', 8 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Agnes Protte' AND c.role_name = 'Requisiten' AND c.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Organisation', 9 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ludger Schalk' AND c.role_name = 'Organisation' AND c.sort_idx = 9);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Organisation', 10 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Organisation' AND c.sort_idx = 10);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Protte', 'Organisation', 11 FROM plays p WHERE p.slug='seniorenrennen-2018' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dieter Protte' AND c.role_name = 'Organisation' AND c.sort_idx = 11);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('auf-gute-nachbarschaft-2017', 2017, 'Auf gute Nachbarschaft', 'Auf und hinter der Bühne', 'Auf gute Nachbarschaft', 'Der Frühling ist erwacht, doch bei den Familien Aumüller und Dürr läuft das Leben in seinen geregelten Bahnen weiter. Jeden Abend kommen die beiden Freunde Hans-Dieter und Ernst-Wolfgang nach einem harten und stressreichen Tag im Amt mit schmerzenden Füßen und erschöpft von der Arbeit zurück. Bereits am Hofeingang werden sie von Ihren Ehefrauen Irmtrud und Rosemarie mit Strickweste und Hausschuhen „liebevoll“ und aufopfernd empfangen und versorgt. Das ist auch dringend erforderlich, denn die Herren sitzen jede Nacht in der Dorfscheune, um den heimischen Maibaum vor der Aufstellung vor Übergriffen zu schützen! Zusammen mit dem Dienst im Amt und der nebenberuflichen Schwarzbrennerei von Schnaps eine nahezu unmenschliche Arbeitsbelastung.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Martinus Förster', 'Hans-Dieter Aumüller', 0 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Martinus Förster' AND pp.role_name = 'Hans-Dieter Aumüller' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Schmitz', 'Rosemarie Aumüller', 1 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Schmitz' AND pp.role_name = 'Rosemarie Aumüller' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Pottmeier', 'Ernst Wolfgang Dürr', 2 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Pottmeier' AND pp.role_name = 'Ernst Wolfgang Dürr' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Irmtrud Dürr', 3 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Irmtrud Dürr' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Ulrike Henneberger', 4 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Stressler' AND pp.role_name = 'Ulrike Henneberger' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Alina Ottensmeier', 'Margarete Henneberger', 5 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Alina Ottensmeier' AND pp.role_name = 'Margarete Henneberger' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Mathieu Kößmeier', 'Klaus Küster', 6 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Mathieu Kößmeier' AND pp.role_name = 'Klaus Küster' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Toni Engelmeier', 'Friedhelm Bischof', 7 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Toni Engelmeier' AND pp.role_name = 'Friedhelm Bischof' AND pp.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Regie', 0 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Maria Strunz', 'Souffleuse', 1 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Maria Strunz' AND c.role_name = 'Souffleuse' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Katharina Schmidt', 'Souffleuse', 2 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Katharina Schmidt' AND c.role_name = 'Souffleuse' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Maske', 3 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Maske' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Meinolf Berkemeier', 'Bühnenbau', 4 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Meinolf Berkemeier' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dirk Bertelsmeier', 'Bühnenbau', 5 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dirk Bertelsmeier' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ferdi Remmert', 'Bühnenbau', 6 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ferdi Remmert' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Georg Lütkewittte', 'Technik', 7 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Georg Lütkewittte' AND c.role_name = 'Technik' AND c.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Agnes Protte', 'Requisiten', 8 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Agnes Protte' AND c.role_name = 'Requisiten' AND c.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Organisation', 9 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ludger Schalk' AND c.role_name = 'Organisation' AND c.sort_idx = 9);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Organisation', 10 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Organisation' AND c.sort_idx = 10);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Protte', 'Organisation', 11 FROM plays p WHERE p.slug='auf-gute-nachbarschaft-2017' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dieter Protte' AND c.role_name = 'Organisation' AND c.sort_idx = 11);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('der-heiler-von-boke-2016', 2016, 'Der Heiler von Boke', NULL, 'Der Heiler von Boke', 'Ihr Schauspielerisches Talent bewiesen insgesamt 10 Akteure bei der Komödie „Der Heiler von Boke“ von Bernd Kietzke ( Im Original der Heiler von Wintersheim).', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Toni Engelmeier', 'Dr. Johannes Bacchus', 0 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Toni Engelmeier' AND pp.role_name = 'Dr. Johannes Bacchus' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Lore Ley', 1 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Stressler' AND pp.role_name = 'Lore Ley' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Martinus Förster', 'Hans Werthmann', 2 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Martinus Förster' AND pp.role_name = 'Hans Werthmann' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Minna Moritz', 3 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Minna Moritz' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Schmitz', 'Wilma Öfter', 4 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Schmitz' AND pp.role_name = 'Wilma Öfter' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Madeline Förster', 'Chantal Bollermann', 5 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Madeline Förster' AND pp.role_name = 'Chantal Bollermann' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Mathieu Kößmeier', 'Max Moritz', 6 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Mathieu Kößmeier' AND pp.role_name = 'Max Moritz' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Brüning', 'Ambrosia Teufel', 7 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Brüning' AND pp.role_name = 'Ambrosia Teufel' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Christina Höber', 'Lisa Groß', 8 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Christina Höber' AND pp.role_name = 'Lisa Groß' AND pp.sort_idx = 8);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Pottmeier', 'Eberhard Kühlmann', 9 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Pottmeier' AND pp.role_name = 'Eberhard Kühlmann' AND pp.sort_idx = 9);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Regie', 0 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Birgit Wilmes', 'Souffleuse', 1 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Birgit Wilmes' AND c.role_name = 'Souffleuse' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Maske', 2 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Maske' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Meinolf Berkemeier', 'Bühnenbau', 3 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Meinolf Berkemeier' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dirk Bertelsmeier', 'Bühnenbau', 4 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dirk Bertelsmeier' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ferdi Remmert', 'Bühnenbau', 5 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ferdi Remmert' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Agnes Protte', 'Requisiten', 6 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Agnes Protte' AND c.role_name = 'Requisiten' AND c.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Georg Lütkewitte', 'Technik', 7 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Georg Lütkewitte' AND c.role_name = 'Technik' AND c.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Stefanie Manshardt', 'Technik', 8 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Stefanie Manshardt' AND c.role_name = 'Technik' AND c.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Christian Manshardt', 'Technik', 9 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Christian Manshardt' AND c.role_name = 'Technik' AND c.sort_idx = 9);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Organisation', 10 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ludger Schalk' AND c.role_name = 'Organisation' AND c.sort_idx = 10);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Organisation', 11 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Organisation' AND c.sort_idx = 11);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Protte', 'Organisation', 12 FROM plays p WHERE p.slug='der-heiler-von-boke-2016' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dieter Protte' AND c.role_name = 'Organisation' AND c.sort_idx = 12);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('maenner-im-herbst-2015', 2015, 'Männer im Herbst', 'Auf und hinter der Bühne', 'Männer im Herbst', 'Karl „Charly“ Schulze (Dieter Pottmeier) und Tizian von Bumhold (Martinus Förster) stehen
kurz vor der Scheidung und bilden notgedrungen eine Wohngemeinschaft bei der 
Familie Bakes. (Moni Schmitz und Toni Engelmeier)
Die resolute Hauswirtin Fr. Bakes verhindert dass die beiden Herren außer Rand und Band geraten. Für Unfrieden sorgen die nach Unterhalt gierenden Noch-Ehefrauen (Marlies Köthenbürger und Manuela Brüning) mit Ihrer Scheidungsanwältin (Manuela Stressler).
Die beiden Ehemänner entwickeln echtes Talent, die teils tragischen, teils verrückten Alltagssituationen zu meistern und werden zu Lebenskünstlern, die das Leben der 
Tochter Lilli Bakes (Madeline Förster) und Ihrem Freund den Postboten „Päckchen“ (Mathieu Kößmeier) in die richtige Bahn lenkt.', NULL, 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Pottmeier', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 0 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dieter Pottmeier' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Martinus Förster', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 1 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Martinus Förster' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Moni Schmitz', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 2 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Moni Schmitz' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Toni Engelmeier', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 3 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Toni Engelmeier' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Madeleine Förster', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 4 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Madeleine Förster' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Streßler', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 5 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Manuela Streßler' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Brünning', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 6 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Manuela Brünning' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 7 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Marlies Köthenbürger' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Mathieu Kößmeier', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 8 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Mathieu Kößmeier' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 9 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 9);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Stefanie Manshardt', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 10 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Stefanie Manshardt' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 10);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Birgit Wilmes', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 11 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Birgit Wilmes' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 11);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Agnes Protte', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 12 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Agnes Protte' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 12);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Meinolf Berkemeier', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 13 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Meinolf Berkemeier' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 13);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dirk Bertelsmeier', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 14 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dirk Bertelsmeier' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 14);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ferdi Remmert', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 15 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ferdi Remmert' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 15);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Georg Lütkewitte', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 16 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Georg Lütkewitte' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 16);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Christian Manshardt', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 17 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Christian Manshardt' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 17);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 18 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 18);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation', 19 FROM plays p WHERE p.slug='maenner-im-herbst-2015' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ludger Schalk' AND c.role_name = 'Karl „Charly“ Schulze:
Tizian von Bumholdt:
Berta Backes:
Heinz Backes:
Lilli Backes:
Verena Trenner:
Elvira von Bumholdt:
Constanze Schulze:
Jens „Päckchen“ Stempel:
Regie:
Souffleuse:
Maske:
Requisiten:
Bühnenbau:
Technik:
Organisation' AND c.sort_idx = 19);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('sohn-guenstig-abzugeben-2014', 2014, 'Sohn günstig abzugeben', 'Auf und hinter der Bühne', 'Sohn günstig abzugeben', 'Nein, das gibt es doch heute nicht mehr? Oder doch? Thomas Hansen ist fast 40 Jahre alt und wohnt immer noch zu hause. Mutter Selma ist sehr froh darüber und bedient ihn hinten und vorne. Vater Siegfried möchte gerne, dass er heiratet und auszieht. Siggi überredet seine Frau eine Heiratsanzeige für den Sohn aufzugeben.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Moni Schmitz', 'Selma Hansen', 0 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Moni Schmitz' AND pp.role_name = 'Selma Hansen' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Toni Engelmeier', 'Siegfried Hansen', 1 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Toni Engelmeier' AND pp.role_name = 'Siegfried Hansen' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Pottmeier', 'Thomas Hansen', 2 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Pottmeier' AND pp.role_name = 'Thomas Hansen' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Brüning', 'Elvira Bremer', 3 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Brüning' AND pp.role_name = 'Elvira Bremer' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Heidi Lohrbach', 4 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Stressler' AND pp.role_name = 'Heidi Lohrbach' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Dr. Ilona Kaminski', 5 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Dr. Ilona Kaminski' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Martinus Förster', 'Hans-Joachim Müller', 6 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Martinus Förster' AND pp.role_name = 'Hans-Joachim Müller' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Pottmeier', 'Norbert Julius Fengler', 7 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Pottmeier' AND pp.role_name = 'Norbert Julius Fengler' AND pp.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Regie', 0 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Stefanie Manshardt', 'Regie', 1 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Stefanie Manshardt' AND c.role_name = 'Regie' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Birgit Wilmes', 'Souffleuse', 2 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Birgit Wilmes' AND c.role_name = 'Souffleuse' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Maske', 3 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Maske' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Agnes Protte', 'Requisiten', 4 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Agnes Protte' AND c.role_name = 'Requisiten' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Meinolf Berkemeier', 'Bühnenbau', 5 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Meinolf Berkemeier' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dirk Bertelsmeier', 'Technik', 6 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dirk Bertelsmeier' AND c.role_name = 'Technik' AND c.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ferdi Remmert', 'Technik', 7 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ferdi Remmert' AND c.role_name = 'Technik' AND c.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Georg Lütkewitte', 'Organisation', 8 FROM plays p WHERE p.slug='sohn-guenstig-abzugeben-2014' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Georg Lütkewitte' AND c.role_name = 'Organisation' AND c.sort_idx = 8);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('latein-fuer-toechter-2013', 2013, 'Latein für Töchter', 'Auf und hinter der Bühne', 'Latein für Töchter', 'In der gut besuchten Aufführung „LATEIN FÜR TÖCHTER“  kam das Publikum voll auf seine Kosten. Die Laienspieler spielten sehr professionell und brachten die Zuschauer zum Toben.  ', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Tessa Flint', 0 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Tessa Flint' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Andreas „Atti“ Bade', 'Gregor Flint', 1 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Andreas „Atti“ Bade' AND pp.role_name = 'Gregor Flint' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Christina Höber', 'Nicki Flint', 2 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Christina Höber' AND pp.role_name = 'Nicki Flint' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Schmitz', 'Nele Higgens', 3 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Schmitz' AND pp.role_name = 'Nele Higgens' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Dorothee (Doro) Stonewell', 4 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Stressler' AND pp.role_name = 'Dorothee (Doro) Stonewell' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Thorsten Höber', 'Stefano Papavonikistepavikolos', 5 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Thorsten Höber' AND pp.role_name = 'Stefano Papavonikistepavikolos' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Ricarda Bade', 'Laura Aston', 6 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Ricarda Bade' AND pp.role_name = 'Laura Aston' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Pottmeier', 'Norbert Julius Fengler', 7 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Pottmeier' AND pp.role_name = 'Norbert Julius Fengler' AND pp.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie', 0 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Regie', 1 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Regie' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Birgit Wilmes', 'Souffleuse', 2 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Birgit Wilmes' AND c.role_name = 'Souffleuse' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Maske', 3 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Maske' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Robert Zufacher', 'Bühnenbau', 4 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Robert Zufacher' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Protte', 'Bühnenbau', 5 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dieter Protte' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Agnes Protte', 'Requisiten', 6 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Agnes Protte' AND c.role_name = 'Requisiten' AND c.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Organisation', 7 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Organisation' AND c.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Organisation', 8 FROM plays p WHERE p.slug='latein-fuer-toechter-2013' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ludger Schalk' AND c.role_name = 'Organisation' AND c.sort_idx = 8);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('akt-mit-blume-2012', 2012, 'Akt mit Blume', 'Auf und hinter der Bühne', 'Akt mit Blume', 'Albert Bauer (Thorsten Höber) hat es in vielerlei Hinsicht nicht leicht. Neben den Problemen und Herausforderungen des Alltags hat er auch regelmäßig mit seiner unausstehlichen Schwiegermutter Klothilde Rommel (Monika Schmitz) zu kämpfen. Für sie ist Albert ein perverser „Sex-Gorilla“. Die Scheidung ihrer armen Tochter Muriel (Marlies Köthenbürger)', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Schmitz', 'Klothilde Rommel', 0 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Schmitz' AND pp.role_name = 'Klothilde Rommel' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Andreas „Atti“ Bade', 'Wilfried Törner', 1 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Andreas „Atti“ Bade' AND pp.role_name = 'Wilfried Törner' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Muriel Bauer', 2 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Muriel Bauer' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Torsten Höber', 'Albert Bauer', 3 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Torsten Höber' AND pp.role_name = 'Albert Bauer' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Virginia Braun', 4 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Stressler' AND pp.role_name = 'Virginia Braun' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Pottmeier', 'Conny Jensen', 5 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Pottmeier' AND pp.role_name = 'Conny Jensen' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Toni Engelmeier', 'Elias Nockel', 6 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Toni Engelmeier' AND pp.role_name = 'Elias Nockel' AND pp.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie', 0 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Regie', 1 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Regie' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Birgit Wilmes', 'Souffleuse', 2 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Birgit Wilmes' AND c.role_name = 'Souffleuse' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Maske', 3 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Maske' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Agnes Protte', 'Requisiten', 4 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Agnes Protte' AND c.role_name = 'Requisiten' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Robert Zufacher', 'Bühnenbauer', 5 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Robert Zufacher' AND c.role_name = 'Bühnenbauer' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Protte', 'Bühnenbauer', 6 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dieter Protte' AND c.role_name = 'Bühnenbauer' AND c.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk / Josef Kirchhelle', 'Organisation', 7 FROM plays p WHERE p.slug='akt-mit-blume-2012' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ludger Schalk / Josef Kirchhelle' AND c.role_name = 'Organisation' AND c.sort_idx = 7);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('liebling-es-ist-angerichtet-2011', 2011, 'Liebling, es ist angerichtet', 'Auf und hinter der Bühne', 'Liebling, es ist angerichtet', 'Julie Sanders glaubt, von ihrer verstorbenen Tante eine ganz normale Pension geerbt zu haben. Sie weiß nicht, dass es sich in Wahrheit um ein Freudenhaus handelt.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Julia Sanders', 0 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Julia Sanders' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Pottmeier', 'Horatio Schmölzer', 1 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Pottmeier' AND pp.role_name = 'Horatio Schmölzer' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Christina Peters', 'Natja Dupont', 2 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Christina Peters' AND pp.role_name = 'Natja Dupont' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Lilly Obermaier', 3 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Stressler' AND pp.role_name = 'Lilly Obermaier' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Andreas „Atti“ Bade', 'Jo Beutel', 4 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Andreas „Atti“ Bade' AND pp.role_name = 'Jo Beutel' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Thorsten Höber', 'Bobbo', 5 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Thorsten Höber' AND pp.role_name = 'Bobbo' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Toni Engelmeier', 'Gottlieb Knittel', 6 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Toni Engelmeier' AND pp.role_name = 'Gottlieb Knittel' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Heinrich Fraune', 'Julius Knittel', 7 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Heinrich Fraune' AND pp.role_name = 'Julius Knittel' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Schmitz', 'Herta Popp', 8 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Schmitz' AND pp.role_name = 'Herta Popp' AND pp.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie', 0 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Regie', 1 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Regie' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Maske', 2 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Maske' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Birgit Wilmes', 'Souffleuse', 3 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Birgit Wilmes' AND c.role_name = 'Souffleuse' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Robert Zufacher', 'Bühnenbau', 4 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Robert Zufacher' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Protte', 'Bühnenbau', 5 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Dieter Protte' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Agnes Protte', 'Requisiten', 6 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Agnes Protte' AND c.role_name = 'Requisiten' AND c.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Organisation', 7 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ludger Schalk' AND c.role_name = 'Organisation' AND c.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Organisation', 8 FROM plays p WHERE p.slug='liebling-es-ist-angerichtet-2011' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Organisation' AND c.sort_idx = 8);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('liebe-ist-ein-seltsames-spiel-2009', 2009, 'Liebe ist ein seltsames Spiel', 'Auf und hinter der Bühne', 'Liebe ist ein seltsames Spiel', '>Kolping Lippeburgtheater Boke: „Gigolo umwirbt Frauenherzen“', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Sabina Strunz', 'Angela von Kessler', 0 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Sabina Strunz' AND pp.role_name = 'Angela von Kessler' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Atti Bade', 'Klaus von Kassler', 1 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Atti Bade' AND pp.role_name = 'Klaus von Kassler' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Carsten Engelmeier', 'Benjamin (genannt Benny)', 2 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Carsten Engelmeier' AND pp.role_name = 'Benjamin (genannt Benny)' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Maria Fehring – Wessinghage', 3 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Stressler' AND pp.role_name = 'Maria Fehring – Wessinghage' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Elisabeth Troja', 'Irma Scholz', 4 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Elisabeth Troja' AND pp.role_name = 'Irma Scholz' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Schmitz', 'Molly', 5 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Schmitz' AND pp.role_name = 'Molly' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Christina Peters', 'Franziska Kortens', 6 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Christina Peters' AND pp.role_name = 'Franziska Kortens' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Pottmeier', 'Antoine Albert de Montpanasse', 7 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Pottmeier' AND pp.role_name = 'Antoine Albert de Montpanasse' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Ingo Strunz', 'Daniel Bendix', 8 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Ingo Strunz' AND pp.role_name = 'Daniel Bendix' AND pp.sort_idx = 8);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Toni Engelmeier', 'Generaldirektor Tenmählen', 9 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Toni Engelmeier' AND pp.role_name = 'Generaldirektor Tenmählen' AND pp.sort_idx = 9);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Thorsten Höber', 'Toni', 10 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Thorsten Höber' AND pp.role_name = 'Toni' AND pp.sort_idx = 10);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Regie + Maske', 0 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Regie + Maske' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie + Maske', 1 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie + Maske' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Birgit Wilmes', 'Souffleuse', 2 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Birgit Wilmes' AND c.role_name = 'Souffleuse' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Robert Zufacher', 'Bühnenbau, Requisite, Organisation', 3 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Robert Zufacher' AND c.role_name = 'Bühnenbau, Requisite, Organisation' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Agnes u. Dieter Protte', 'Bühnenbau, Requisite, Organisation', 4 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Agnes u. Dieter Protte' AND c.role_name = 'Bühnenbau, Requisite, Organisation' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Küche', 5 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Küche' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Küche', 6 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Ludger Schalk' AND c.role_name = 'Küche' AND c.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Brigitte Schalk', 'Ansage', 7 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Brigitte Schalk' AND c.role_name = 'Ansage' AND c.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Team', 'Ansage', 8 FROM plays p WHERE p.slug='liebe-ist-ein-seltsames-spiel-2009' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Team' AND c.role_name = 'Ansage' AND c.sort_idx = 8);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('der-braeutigam-meiner-frau-2007', 2007, 'Der Bräutigam meiner Frau', 'Auf und hinter der Bühne', 'Der Bräutigam meiner Frau', 'Hella und Theodor sind glücklich verheiratet. Nur das Geld reicht nicht so ganz. Da ist es nicht ungünstig, dass Hella von ihren amerikanischen Verwandten regelmäßig finanzielle Unterstützung erhält – allerdings unter der Bedingung, dass sie noch nicht verheiratet ist. Aber dann kommt die reiche Verwandtschaft aus Übersee höchstpersönlich angereist – und Theodor muss schon mal die Rolle der Haushälterin übernehmen, um das Specktakel verfolgen zu können. Dass sich der steinreiche Onkel Archibald auf geheime Pfade begibt, um Haushälterin „Mathilde – Theo“ zu erobern, war natürlich nicht eingeplant', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Reinhard Kappius', 'Dr. Theodor Schröder', 0 FROM plays p WHERE p.slug='der-braeutigam-meiner-frau-2007' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Reinhard Kappius' AND pp.role_name = 'Dr. Theodor Schröder' AND pp.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Regie + Maske', 0 FROM plays p WHERE p.slug='der-braeutigam-meiner-frau-2007' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Regie + Maske' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie + Maske', 1 FROM plays p WHERE p.slug='der-braeutigam-meiner-frau-2007' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie + Maske' AND c.sort_idx = 1);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('und-der-tag-kann-kommen-2005', 2005, '…und der Tag kann kommen', 'Auf und hinter der Bühne', '…und der Tag kann kommen', 'Als die drei Clochards: Uso, Pflaume und Königstein von einem Rechtsanwalt aufgesucht werden, wissen sie nicht, ob sie lachen oder weinen sollen.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Hildegard Ende', 'Martha Usokowsky „Uso“', 0 FROM plays p WHERE p.slug='und-der-tag-kann-kommen-2005' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Hildegard Ende' AND pp.role_name = 'Martha Usokowsky „Uso“' AND pp.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Zimmer', 'Regie + Maske', 0 FROM plays p WHERE p.slug='und-der-tag-kann-kommen-2005' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Zimmer' AND c.role_name = 'Regie + Maske' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Birgit Wilmes', 'Souffleuse', 1 FROM plays p WHERE p.slug='und-der-tag-kann-kommen-2005' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Birgit Wilmes' AND c.role_name = 'Souffleuse' AND c.sort_idx = 1);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('pretty-belinda-2004', 2004, 'Pretty Belinda', 'Auf und hinter der Bühne', 'Pretty Belinda', 'Jede Frau braucht eine „beste Freundin“, so der Volksmund. Belinda hat deren gleich zwei. Maggy (Manuela Stressler) und Fiona (Hildegard Ende) spendieren ihr ein Verwöhn-Wochenende im Wellness Hotel „Mutamento“.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michael Rinne', 'Alan Hornwal', 0 FROM plays p WHERE p.slug='pretty-belinda-2004' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michael Rinne' AND pp.role_name = 'Alan Hornwal' AND pp.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Atti Bade', 'Regie', 0 FROM plays p WHERE p.slug='pretty-belinda-2004' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Atti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Atti Bade', 'Bühnenbau', 1 FROM plays p WHERE p.slug='pretty-belinda-2004' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Atti Bade' AND c.role_name = 'Bühnenbau' AND c.sort_idx = 1);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('kurzschluesse-2003', 2003, 'Kurzschlüsse', 'Auf und hinter der Bühne', 'Kurzschlüsse', 'Im Hause Nudelbaum herrscht Chaos. Rudi Nudelbaum liegt mit der Kosmetikberaterin', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michael Rinne', 'Rudi Nudelbaum', 0 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michael Rinne' AND pp.role_name = 'Rudi Nudelbaum' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Schmitz', 'Adelheit Nudelbaum', 1 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Schmitz' AND pp.role_name = 'Adelheit Nudelbaum' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Beate Nudelbaum', 2 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Beate Nudelbaum' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Hildegard Ende', 'Jaqueline Thessiè', 3 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Hildegard Ende' AND pp.role_name = 'Jaqueline Thessiè' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Toni Engelmeier', 'Bodo Mückenmacher', 4 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Toni Engelmeier' AND pp.role_name = 'Bodo Mückenmacher' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuel Stressler', 'Hildegard Roseblom', 5 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuel Stressler' AND pp.role_name = 'Hildegard Roseblom' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Peter Krämmer', 'Charly', 6 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Peter Krämmer' AND pp.role_name = 'Charly' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Atti Bade', 'Dieter Bohlen', 7 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Atti Bade' AND pp.role_name = 'Dieter Bohlen' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Ende', 'Polizist', 8 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Ende' AND pp.role_name = 'Polizist' AND pp.sort_idx = 8);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Peter Seidel', '1.Wärter', 9 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Peter Seidel' AND pp.role_name = '1.Wärter' AND pp.sort_idx = 9);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', '2. Wärter', 10 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Ludger Schalk' AND pp.role_name = '2. Wärter' AND pp.sort_idx = 10);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie', 0 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Martina Hecker', 'Souffleuse', 1 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Martina Hecker' AND c.role_name = 'Souffleuse' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Robert Zufacher', 'Bühnenbau, Requisite', 2 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Robert Zufacher' AND c.role_name = 'Bühnenbau, Requisite' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Kirchhelle', 'Regie', 3 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Kirchhelle' AND c.role_name = 'Regie' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Souffleuse', 4 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Souffleuse' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Andreas Hermes', 'Bühnenbau, Requisite', 5 FROM plays p WHERE p.slug='kurzschluesse-2003' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Andreas Hermes' AND c.role_name = 'Bühnenbau, Requisite' AND c.sort_idx = 5);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('spanien-ole-2002', 2002, 'Spanien olé', 'Auf und hinter der Bühne', 'Spanien olé', 'Für Familie Meckerer ist dies der zwanzigste Urlaub in Spanien. Leider ist der Wunsch von Klaus Meckerer nicht in Erfüllung gegangen:', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Ende', 'Klaus Meckerer', 0 FROM plays p WHERE p.slug='spanien-ole-2002' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Ende' AND pp.role_name = 'Klaus Meckerer' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Hildegard Ende', 'Erika Meckerer', 1 FROM plays p WHERE p.slug='spanien-ole-2002' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Hildegard Ende' AND pp.role_name = 'Erika Meckerer' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Evi Meckerer', 2 FROM plays p WHERE p.slug='spanien-ole-2002' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Evi Meckerer' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michael Rinne', 'Ludwig Meckerer', 3 FROM plays p WHERE p.slug='spanien-ole-2002' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michael Rinne' AND pp.role_name = 'Ludwig Meckerer' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Peter Seidel', 'Pedro', 4 FROM plays p WHERE p.slug='spanien-ole-2002' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Peter Seidel' AND pp.role_name = 'Pedro' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Schmitz', 'Maria', 5 FROM plays p WHERE p.slug='spanien-ole-2002' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Schmitz' AND pp.role_name = 'Maria' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Elisabeth Troja', 'Elenore Pingelig', 6 FROM plays p WHERE p.slug='spanien-ole-2002' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Elisabeth Troja' AND pp.role_name = 'Elenore Pingelig' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Heinrich Pingelig', 7 FROM plays p WHERE p.slug='spanien-ole-2002' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Ludger Schalk' AND pp.role_name = 'Heinrich Pingelig' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Atti Bade', 'Heinz – Dieter', 8 FROM plays p WHERE p.slug='spanien-ole-2002' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Atti Bade' AND pp.role_name = 'Heinz – Dieter' AND pp.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie', 0 FROM plays p WHERE p.slug='spanien-ole-2002' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Souffleuse', 1 FROM plays p WHERE p.slug='spanien-ole-2002' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Manuela Stressler' AND c.role_name = 'Souffleuse' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Robert Zufacher', 'Bühnenbau, Requisite', 2 FROM plays p WHERE p.slug='spanien-ole-2002' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Robert Zufacher' AND c.role_name = 'Bühnenbau, Requisite' AND c.sort_idx = 2);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('einer-spinnt-immer-2001', 2001, 'Einer spinnt immer', 'Auf und hinter der Bühne', 'Einer spinnt immer', 'Otto Ofenloch, ein vermögender Privatier, möchte unbedingt einmal eine Irrenanstalt von innen kennenlernen. Sein Neffe Ottfried ist in die Nichte Sieglinde der Pensionsbesitzerin Liselotte Ballermann verliebt. Sieglinde schwindelt ihm vor, die Pension sei eine private Heilanstalt. Hintergedanke: Otto Ofenloch soll der angeschlagenen Pension finanziell unter die Arme greifen.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Elisabeth Troja', 'Liselotte Ballermann', 0 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Elisabeth Troja' AND pp.role_name = 'Liselotte Ballermann' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Siglinde', 1 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Stressler' AND pp.role_name = 'Siglinde' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Andreas Bade', 'Ladislaus Locke', 2 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Andreas Bade' AND pp.role_name = 'Ladislaus Locke' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michael Rinne', 'Otto Ofenloch', 3 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michael Rinne' AND pp.role_name = 'Otto Ofenloch' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Ottfried Ofenloch', 4 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Ludger Schalk' AND pp.role_name = 'Ottfried Ofenloch' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Hildegard Ende', 'Florence Wipperling', 5 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Hildegard Ende' AND pp.role_name = 'Florence Wipperling' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Peter Seidel', 'Detlef Wipperling', 6 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Peter Seidel' AND pp.role_name = 'Detlef Wipperling' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Jochen Schröder', 'Julius Ludwig', 7 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Jochen Schröder' AND pp.role_name = 'Julius Ludwig' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Ende', 'Egon von Schönborn', 8 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Ende' AND pp.role_name = 'Egon von Schönborn' AND pp.sort_idx = 8);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Christine Frank', 9 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Christine Frank' AND pp.sort_idx = 9);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Schmitz', 'Ria Baleno', 10 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Schmitz' AND pp.role_name = 'Ria Baleno' AND pp.sort_idx = 10);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie', 0 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Robert Zufacher', 'Bühne', 1 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Robert Zufacher' AND c.role_name = 'Bühne' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Martina Hecker', 'Souffleuse', 2 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Martina Hecker' AND c.role_name = 'Souffleuse' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Giesela Hellinge', 'Maske', 3 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Giesela Hellinge' AND c.role_name = 'Maske' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Kirchhelle', 'Requisite', 4 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Kirchhelle' AND c.role_name = 'Requisite' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Organisation', 5 FROM plays p WHERE p.slug='einer-spinnt-immer-2001' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Organisation' AND c.sort_idx = 5);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('rambazamba-am-lido-makkaroni-2000', 2000, 'Rambazamba am Lido Makkaroni', 'Auf und hinter der Bühne', 'Rambazamba am Lido Makkaroni', 'Eigentlich wollte Fritz Knorbel mit der hübschen Heidi in seinem Ferienhaus an der Adria nur ein paar Tage Urlaub machen.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Ende', 'Fritz Knorbel', 0 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Ende' AND pp.role_name = 'Fritz Knorbel' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Karin Greine', 'Melanie Knorbel', 1 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Karin Greine' AND pp.role_name = 'Melanie Knorbel' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Heidi Knorbel', 2 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Heidi Knorbel' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michael Rinne', 'Alois Schlotterman', 3 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michael Rinne' AND pp.role_name = 'Alois Schlotterman' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Elisabeth Troja', 'Agathe Schlottermann', 4 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Elisabeth Troja' AND pp.role_name = 'Agathe Schlottermann' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Klaus Schlottermann', 5 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Ludger Schalk' AND pp.role_name = 'Klaus Schlottermann' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Hildegard Ende', 'Klementine Mitesser', 6 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Hildegard Ende' AND pp.role_name = 'Klementine Mitesser' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Manuela Stressler', 'Maria Ravioli', 7 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Manuela Stressler' AND pp.role_name = 'Maria Ravioli' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Peter Seidel', 'Mann aus dem Publikum', 8 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Peter Seidel' AND pp.role_name = 'Mann aus dem Publikum' AND pp.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie', 0 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Robert Zufacher', 'Bühne', 1 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Robert Zufacher' AND c.role_name = 'Bühne' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Martina Hecker', 'Souffleuse', 2 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Martina Hecker' AND c.role_name = 'Souffleuse' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Giesela Hellinge', 'Maske', 3 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Giesela Hellinge' AND c.role_name = 'Maske' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Kirchhelle', 'Requisite', 4 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Kirchhelle' AND c.role_name = 'Requisite' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Organisation', 5 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Organisation' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Andreas Bade', 'Werbung', 6 FROM plays p WHERE p.slug='rambazamba-am-lido-makkaroni-2000' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Andreas Bade' AND c.role_name = 'Werbung' AND c.sort_idx = 6);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('hier-sind-sie-richtig-1999', 1999, 'Hier sind Sie richtig', 'Auf und hinter der Bühne', 'Hier sind Sie richtig', 'Premiere : 6.3.1999
Lippeburg Theater: Im Burgtheater sind Sie richtig, Boker Laienschauspieler zeigen turbulenten Schwank, Westfälisches Volksblatt im März 1999.
Spritziges Lustspiel hat Premiere, Lippeburg – Theater: „Hier sind Sie richtig“ Neue Westfälische im März 1999.
5 Aufführungen im Bürgerhaus', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Ende', 'Stefan Witzig', 0 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Ende' AND pp.role_name = 'Stefan Witzig' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Elisabeth Troja', 'Verena Witzig Seine Frau', 1 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Elisabeth Troja' AND pp.role_name = 'Verena Witzig Seine Frau' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Atti Bade', 'Alex, beider Sohn', 2 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Atti Bade' AND pp.role_name = 'Alex, beider Sohn' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Ulli, beider Sohn', 3 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Ludger Schalk' AND pp.role_name = 'Ulli, beider Sohn' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Kerstin, beider Tochter', 4 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Kerstin, beider Tochter' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michael Rinne', 'Opa,', 5 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michael Rinne' AND pp.role_name = 'Opa,' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Hildegard Ende', 'Oma,', 6 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Hildegard Ende' AND pp.role_name = 'Oma,' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Karin Greine', 'Carmen Rost, Verenas Freundin', 7 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Karin Greine' AND pp.role_name = 'Carmen Rost, Verenas Freundin' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Jochen Schröder', 'Pfarrer,', 8 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Jochen Schröder' AND pp.role_name = 'Pfarrer,' AND pp.sort_idx = 8);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Conny Neumann', 'Ethel Wohlrabe, Nachbarin', 9 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Conny Neumann' AND pp.role_name = 'Ethel Wohlrabe, Nachbarin' AND pp.sort_idx = 9);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie', 0 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Bühne', 1 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Bühne' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Robert Zufacher', 'Requisite', 2 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Robert Zufacher' AND c.role_name = 'Requisite' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Kirchhelle', 'Souffleuse', 3 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Kirchhelle' AND c.role_name = 'Souffleuse' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Martina Hecker', 'Maske', 4 FROM plays p WHERE p.slug='hier-sind-sie-richtig-1999' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Martina Hecker' AND c.role_name = 'Maske' AND c.sort_idx = 4);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('eine-verrueckte-familie-1998', 1998, 'Eine verrückte Familie', 'Auf und hinter der Bühne', 'Eine verrückte Familie', 'Premiere: 14.3.1998
1998 war das neue Bürgerhaus fertig. Kulissen und andere Gegenstände, die erforderlich waren, mussten neu erstellt werden. Diese Arbeiten wurden überwiegend von Robert Zufacher, Andreas Bade und Josef Kirchhelle durchgeführt.
Zur ersten Premiere im Bürgerhaus wurden alle ehemaligen Spieler eingeladen.
Lippeburg Theater: Fröhlich deftiger Theaterspaß: „Eine verrückte Familie“
Westfälisches Volksblatt, am 20. März 1998, Laientheater spielt sich in die Herzen der Zuschauer, gelungene Premiere in Boke, Neue Westfälische am,19. März 1998
5 Aufführungen im Bürgerhaus ', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Ende', 'Stefan Witzig', 0 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Ende' AND pp.role_name = 'Stefan Witzig' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Elisabeth Troja', 'Verena Witzig Seine Frau', 1 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Elisabeth Troja' AND pp.role_name = 'Verena Witzig Seine Frau' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Atti Bade', 'Alex, beider Sohn', 2 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Atti Bade' AND pp.role_name = 'Alex, beider Sohn' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Ludger Schalk', 'Ulli, beider Sohn', 3 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Ludger Schalk' AND pp.role_name = 'Ulli, beider Sohn' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Kerstin, beider Tochter', 4 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Kerstin, beider Tochter' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michael Rinne', 'Opa,', 5 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michael Rinne' AND pp.role_name = 'Opa,' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Hildegard Ende', 'Oma,', 6 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Hildegard Ende' AND pp.role_name = 'Oma,' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Karin Greine', 'Carmen Rost, Verenas Freundin', 7 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Karin Greine' AND pp.role_name = 'Carmen Rost, Verenas Freundin' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Jochen Schröder', 'Pfarrer,', 8 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Jochen Schröder' AND pp.role_name = 'Pfarrer,' AND pp.sort_idx = 8);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Conny Neumann', 'Ethel Wohlrabe, Nachbarin', 9 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Conny Neumann' AND pp.role_name = 'Ethel Wohlrabe, Nachbarin' AND pp.sort_idx = 9);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie', 0 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Bühne', 1 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Bühne' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Robert Zufacher', 'Requisite', 2 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Robert Zufacher' AND c.role_name = 'Requisite' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Kirchhelle', 'Souffleuse', 3 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Kirchhelle' AND c.role_name = 'Souffleuse' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Martina Hecker', 'Maske', 4 FROM plays p WHERE p.slug='eine-verrueckte-familie-1998' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Martina Hecker' AND c.role_name = 'Maske' AND c.sort_idx = 4);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('hochzeitstag-mit-hindernissen-1997', 1997, 'Hochzeitstag mit Hindernissen', 'Auf und hinter der Bühne', 'Hochzeitstag mit Hindernissen', 'Ein Blumenstrauß zum Hochzeitstag, eigentlich eine ganz normale Angelegenheit – wenn man nur wüsste von wem.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Ende', 'Martin Brandel', 0 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Ende' AND pp.role_name = 'Martin Brandel' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Elisabeth Troja', 'Angela Brandel', 1 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Elisabeth Troja' AND pp.role_name = 'Angela Brandel' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Liane Brandel', 2 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Liane Brandel' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Karin Greine', 'Biggi Brandel', 3 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Karin Greine' AND pp.role_name = 'Biggi Brandel' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michael Rinne', 'Volker Marian', 4 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michael Rinne' AND pp.role_name = 'Volker Marian' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Hildegard Ende', 'Flora Marian', 5 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Hildegard Ende' AND pp.role_name = 'Flora Marian' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Atti Bade', 'Leo Lang', 6 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Atti Bade' AND pp.role_name = 'Leo Lang' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Susanne Zufacher', 'Irma Neuhaus', 7 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Susanne Zufacher' AND pp.role_name = 'Irma Neuhaus' AND pp.sort_idx = 7);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie', 0 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Bühne', 1 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Bühne' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Robert Zufacher', 'Bühne', 2 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Robert Zufacher' AND c.role_name = 'Bühne' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Kirchhelle', 'Requisite', 3 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Kirchhelle' AND c.role_name = 'Requisite' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Martina Hecker', 'Souffleuse', 4 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Martina Hecker' AND c.role_name = 'Souffleuse' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Giesela Hellinge', 'Maske', 5 FROM plays p WHERE p.slug='hochzeitstag-mit-hindernissen-1997' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Giesela Hellinge' AND c.role_name = 'Maske' AND c.sort_idx = 5);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('strohwitwer-haben-es-schwer-1996', 1996, 'Strohwitwer haben es schwer', 'Auf und hinter der Bühne', 'Strohwitwer haben es schwer', 'Die Frau des Hauses muss einen wichtigen Besuch durchführen.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Ende', 'Simon Kredler,(Strohwittwer)', 0 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Ende' AND pp.role_name = 'Simon Kredler,(Strohwittwer)' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Elisabeth Troja', 'Anni Kredler (seine Frau )', 1 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Elisabeth Troja' AND pp.role_name = 'Anni Kredler (seine Frau )' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Susanne Zufacher', 'Doris Kredler (beider Tochter)', 2 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Susanne Zufacher' AND pp.role_name = 'Doris Kredler (beider Tochter)' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Andreas Bade', 'Michael Haser (Simons Freund)', 3 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Andreas Bade' AND pp.role_name = 'Michael Haser (Simons Freund)' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Karin Greine', 'Lore (Stiefschwester von Michael', 4 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Karin Greine' AND pp.role_name = 'Lore (Stiefschwester von Michael' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michael Rinne', 'Hans Wurst (Nachbar)', 5 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michael Rinne' AND pp.role_name = 'Hans Wurst (Nachbar)' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Hildegard Ende', 'Pia Wurst (Nachbarin)', 6 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Hildegard Ende' AND pp.role_name = 'Pia Wurst (Nachbarin)' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Kitty (Mädchen aus der Stadt)', 7 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Kitty (Mädchen aus der Stadt)' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Rainhard Zufacher', 'Paul Hirsch (Freund von Doris)', 8 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Rainhard Zufacher' AND pp.role_name = 'Paul Hirsch (Freund von Doris)' AND pp.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie', 0 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Bühne', 1 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Bühne' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Reinhard', 'Bühne', 2 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Reinhard' AND c.role_name = 'Bühne' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Kirchhelle', 'Requisite', 3 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Kirchhelle' AND c.role_name = 'Requisite' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Martina Hecker', 'Souffleuse', 4 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Martina Hecker' AND c.role_name = 'Souffleuse' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Giesela Hellinge', 'Maske', 5 FROM plays p WHERE p.slug='strohwitwer-haben-es-schwer-1996' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Giesela Hellinge' AND c.role_name = 'Maske' AND c.sort_idx = 5);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('antje-raeumt-auf-1995', 1995, 'Antje räumt auf', 'Auf und hinter der Bühne', 'Antje räumt auf', 'Premiere: 18.3.1995
Lippeburg Theater: Szenenapplaus für Boker Laienschauspieler
Neue Westfälische am 20.3.1995
3 Aufführungen im Pfarrheim.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Ende', 'Klaus Schnack (Bauer)', 0 FROM plays p WHERE p.slug='antje-raeumt-auf-1995' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Ende' AND pp.role_name = 'Klaus Schnack (Bauer)' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Rainer Hübler', 'Pit Schnack (sein Bruder)', 1 FROM plays p WHERE p.slug='antje-raeumt-auf-1995' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Rainer Hübler' AND pp.role_name = 'Pit Schnack (sein Bruder)' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Elisabeth Troja', 'Antje Rotermund (Dienstmädchen)', 2 FROM plays p WHERE p.slug='antje-raeumt-auf-1995' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Elisabeth Troja' AND pp.role_name = 'Antje Rotermund (Dienstmädchen)' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Hildegard Ende', 'Male Thielen', 3 FROM plays p WHERE p.slug='antje-raeumt-auf-1995' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Hildegard Ende' AND pp.role_name = 'Male Thielen' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Karin Greine', 'Sanna Thielen (ihre Tochter)', 4 FROM plays p WHERE p.slug='antje-raeumt-auf-1995' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Karin Greine' AND pp.role_name = 'Sanna Thielen (ihre Tochter)' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Andreas Bade', 'Hinrich Siemsen (Seemann)', 5 FROM plays p WHERE p.slug='antje-raeumt-auf-1995' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Andreas Bade' AND pp.role_name = 'Hinrich Siemsen (Seemann)' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Jochen Schröder', 'Ruhlans (reicher Fabrikant)', 6 FROM plays p WHERE p.slug='antje-raeumt-auf-1995' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Jochen Schröder' AND pp.role_name = 'Ruhlans (reicher Fabrikant)' AND pp.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie', 0 FROM plays p WHERE p.slug='antje-raeumt-auf-1995' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Bühne', 1 FROM plays p WHERE p.slug='antje-raeumt-auf-1995' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Bühne' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Reinhard Zufacher', 'Requisite', 2 FROM plays p WHERE p.slug='antje-raeumt-auf-1995' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Reinhard Zufacher' AND c.role_name = 'Requisite' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Kirchhelle', 'Souffleuse', 3 FROM plays p WHERE p.slug='antje-raeumt-auf-1995' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Kirchhelle' AND c.role_name = 'Souffleuse' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Eva Hübler', 'Maske', 4 FROM plays p WHERE p.slug='antje-raeumt-auf-1995' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Eva Hübler' AND c.role_name = 'Maske' AND c.sort_idx = 4);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('good-morning-mr-mayer-1994', 1994, 'Good Morning Mr. Mayer', 'Auf und hinter der Bühne', 'Good Morning Mr. Mayer', 'Mister Mayer und Partner, Millionär und König riesiger Rinderherden aus Texas!? Er hat sich in dem Hotel „Zur Sonne“ in Bielefeld eingemietet und will in Deutschland „Neue Märkte“ erschließen', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michael Rinne', 'Gustav Frosch', 0 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michael Rinne' AND pp.role_name = 'Gustav Frosch' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Elisabeth Troja', 'Elvira Brammel', 1 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Elisabeth Troja' AND pp.role_name = 'Elvira Brammel' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Ende', 'Guidio Brammel', 2 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Ende' AND pp.role_name = 'Guidio Brammel' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Andreas (Atti) Bade', 'Egon Brammel', 3 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Andreas (Atti) Bade' AND pp.role_name = 'Egon Brammel' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Rainer Hübler', 'Mister Mayer', 4 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Rainer Hübler' AND pp.role_name = 'Mister Mayer' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Conny Neumann', 'Giselle', 5 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Conny Neumann' AND pp.role_name = 'Giselle' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Rosi Ritter', 6 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Rosi Ritter' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Hildegard Ende', 'Lotte Huhn', 7 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Hildegard Ende' AND pp.role_name = 'Lotte Huhn' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Jochen Schröder', 'Kommissar Lauer', 8 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Jochen Schröder' AND pp.role_name = 'Kommissar Lauer' AND pp.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gerti Bade', 'Regie', 0 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gerti Bade' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Bühne', 1 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Bühne' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Kirchhelle', 'Requisite', 2 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Kirchhelle' AND c.role_name = 'Requisite' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Eva Hübler', 'Requisite', 3 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Eva Hübler' AND c.role_name = 'Requisite' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Martina Hecker', 'Souffleuse', 4 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Martina Hecker' AND c.role_name = 'Souffleuse' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Giesela Hellinge', 'Maske', 5 FROM plays p WHERE p.slug='good-morning-mr-mayer-1994' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Giesela Hellinge' AND c.role_name = 'Maske' AND c.sort_idx = 5);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('wunder-gibt-es-immer-wieder-1993', 1993, 'Wunder gibt es immer wieder', 'Auf und hinter der Bühne', 'Wunder gibt es immer wieder', 'Der Hof von Bauer Krummholz steht kurz vor der Pleite, guter Rat ist teuer.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michael Rinne', 'Opa Berger', 0 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michael Rinne' AND pp.role_name = 'Opa Berger' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Elisabeth Troja', 'Walburger Krummholz', 1 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Elisabeth Troja' AND pp.role_name = 'Walburger Krummholz' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Ende', 'Michael Krummholz', 2 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Ende' AND pp.role_name = 'Michael Krummholz' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Andreas (Atti) Bade', 'Alfred (Fred) Krummholz', 3 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Andreas (Atti) Bade' AND pp.role_name = 'Alfred (Fred) Krummholz' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Rainer Hübler', 'Otto Nußbaum', 4 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Rainer Hübler' AND pp.role_name = 'Otto Nußbaum' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Resi Peters', 'Lady Nußbaum', 5 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Resi Peters' AND pp.role_name = 'Lady Nußbaum' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Marlies Köthenbürger', 'Wilma Klappe', 6 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Marlies Köthenbürger' AND pp.role_name = 'Wilma Klappe' AND pp.sort_idx = 6);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Edeltraut Eschenbüscher', 'Tante Eulalia', 7 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Edeltraut Eschenbüscher' AND pp.role_name = 'Tante Eulalia' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Daniel Friedrichs', 'Seppel', 8 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Daniel Friedrichs' AND pp.role_name = 'Seppel' AND pp.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Edeltraut Eschenbüscher', 'Regie', 0 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Edeltraut Eschenbüscher' AND c.role_name = 'Regie' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Bühne', 1 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Bühne' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Kirchhelle', 'Requisite', 2 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Kirchhelle' AND c.role_name = 'Requisite' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Hildegard Ende', 'Souffleuse', 3 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Hildegard Ende' AND c.role_name = 'Souffleuse' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Giesela Hellinge', 'Maske', 4 FROM plays p WHERE p.slug='wunder-gibt-es-immer-wieder-1993' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Giesela Hellinge' AND c.role_name = 'Maske' AND c.sort_idx = 4);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('ein-harmonisches-haus-1992', 1992, 'Ein harmonisches Haus', 'Auf und hinter der Bühne', 'Ein harmonisches Haus', 'Ein harmonisches Haus von Tilly Hütter, Deutscher Theaterverlag wurde 4 mal im Pfarrheim in Boke aufgeführt', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Andreas „Atti“ Bade', 'Karl Müggensack', 0 FROM plays p WHERE p.slug='ein-harmonisches-haus-1992' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Andreas „Atti“ Bade' AND pp.role_name = 'Karl Müggensack' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Elisabeth Troja', 'Grete Puhl', 1 FROM plays p WHERE p.slug='ein-harmonisches-haus-1992' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Elisabeth Troja' AND pp.role_name = 'Grete Puhl' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Michael Rinne', 'Wilfried Stöpsel', 2 FROM plays p WHERE p.slug='ein-harmonisches-haus-1992' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Michael Rinne' AND pp.role_name = 'Wilfried Stöpsel' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Edeltraut Eschenbüsc', 'Edeltraut Stöpsel', 3 FROM plays p WHERE p.slug='ein-harmonisches-haus-1992' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Edeltraut Eschenbüsc' AND pp.role_name = 'Edeltraut Stöpsel' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Rainer Hübler', 'Klaus – Dieter Puhl', 4 FROM plays p WHERE p.slug='ein-harmonisches-haus-1992' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Rainer Hübler' AND pp.role_name = 'Klaus – Dieter Puhl' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Christiane Bienert', 'Annemarie Seiffert', 5 FROM plays p WHERE p.slug='ein-harmonisches-haus-1992' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Christiane Bienert' AND pp.role_name = 'Annemarie Seiffert' AND pp.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Bühne', 0 FROM plays p WHERE p.slug='ein-harmonisches-haus-1992' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Bühne' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Regina Kirchhelle', 'Requisiten', 1 FROM plays p WHERE p.slug='ein-harmonisches-haus-1992' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Regina Kirchhelle' AND c.role_name = 'Requisiten' AND c.sort_idx = 1);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'M. Neumüller / G. Schmidt', 'Regie', 2 FROM plays p WHERE p.slug='ein-harmonisches-haus-1992' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'M. Neumüller / G. Schmidt' AND c.role_name = 'Regie' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Mechthild Hellinge', 'Souffleuse', 3 FROM plays p WHERE p.slug='ein-harmonisches-haus-1992' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Mechthild Hellinge' AND c.role_name = 'Souffleuse' AND c.sort_idx = 3);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Gisela Hellinge', 'Maske', 4 FROM plays p WHERE p.slug='ein-harmonisches-haus-1992' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Gisela Hellinge' AND c.role_name = 'Maske' AND c.sort_idx = 4);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Edeltraut Eschenbüscher', 'Leitung', 5 FROM plays p WHERE p.slug='ein-harmonisches-haus-1992' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Edeltraut Eschenbüscher' AND c.role_name = 'Leitung' AND c.sort_idx = 5);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Kolping Boke', 'Veranstalter', 6 FROM plays p WHERE p.slug='ein-harmonisches-haus-1992' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Kolping Boke' AND c.role_name = 'Veranstalter' AND c.sort_idx = 6);
INSERT OR IGNORE INTO plays (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current) VALUES ('die-ersatzbraut-1990', 1990, 'Die Ersatzbraut', 'Auf und hinter der Bühne', 'Die Ersatzbraut', 'Die Ersatzbraut von Georg Rolletschke, Verlag Otto Tuch wurde 3 mal im Pfarrheim in Boke aufgeführt.', NULL, 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Elisabeth Troja', 'Tante Berta', 0 FROM plays p WHERE p.slug='die-ersatzbraut-1990' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Elisabeth Troja' AND pp.role_name = 'Tante Berta' AND pp.sort_idx = 0);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Edeltraut Eschenbüscher', 'TINA', 1 FROM plays p WHERE p.slug='die-ersatzbraut-1990' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Edeltraut Eschenbüscher' AND pp.role_name = 'TINA' AND pp.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Pitt Einhaus', 'Eberhard', 2 FROM plays p WHERE p.slug='die-ersatzbraut-1990' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Pitt Einhaus' AND pp.role_name = 'Eberhard' AND pp.sort_idx = 2);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Andreas Bade „Atti“', 'Robert', 3 FROM plays p WHERE p.slug='die-ersatzbraut-1990' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Andreas Bade „Atti“' AND pp.role_name = 'Robert' AND pp.sort_idx = 3);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Maria Neumüller', 'Erika Lenz', 4 FROM plays p WHERE p.slug='die-ersatzbraut-1990' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Maria Neumüller' AND pp.role_name = 'Erika Lenz' AND pp.sort_idx = 4);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Dieter Ende', 'August Hitzig', 5 FROM plays p WHERE p.slug='die-ersatzbraut-1990' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Dieter Ende' AND pp.role_name = 'August Hitzig' AND pp.sort_idx = 5);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Christa Peitz', 'Dolly', 6 FROM plays p WHERE p.slug='die-ersatzbraut-1990' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Christa Peitz' AND pp.role_name = 'Dolly' AND pp.sort_idx = 6);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Josef Kirchhelle', 'Bühne', 0 FROM plays p WHERE p.slug='die-ersatzbraut-1990' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Josef Kirchhelle' AND c.role_name = 'Bühne' AND c.sort_idx = 0);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Frau Einhaus', 'Souffleuse', 1 FROM plays p WHERE p.slug='die-ersatzbraut-1990' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Frau Einhaus' AND c.role_name = 'Souffleuse' AND c.sort_idx = 1);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Monika Remmert', 'Kasse', 7 FROM plays p WHERE p.slug='die-ersatzbraut-1990' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Monika Remmert' AND pp.role_name = 'Kasse' AND pp.sort_idx = 7);
INSERT INTO play_players (play_id, name, role_name, sort_idx) SELECT p.id, 'Brigitte Eichhorn', 'Idee', 8 FROM plays p WHERE p.slug='die-ersatzbraut-1990' AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id = p.id AND pp.name = 'Brigitte Eichhorn' AND pp.role_name = 'Idee' AND pp.sort_idx = 8);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Edeltraut Eschenbüscher', 'Regie', 2 FROM plays p WHERE p.slug='die-ersatzbraut-1990' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Edeltraut Eschenbüscher' AND c.role_name = 'Regie' AND c.sort_idx = 2);
INSERT INTO play_contributors (play_id, name, role_name, sort_idx) SELECT p.id, 'Günter Schmidt', 'Veranstalter', 3 FROM plays p WHERE p.slug='die-ersatzbraut-1990' AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id = p.id AND c.name = 'Günter Schmidt' AND c.role_name = 'Veranstalter' AND c.sort_idx = 3);



-- ===== FIX 1: Männer im Herbst (2015) korrekt als Cast & Team =====
-- (alte, falsche "Contributor"-Zeilen mit dem Sammel-Text bleiben wirkungslos,
--  wir ergänzen die korrekten Datensätze)

-- Cast
INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Dieter Pottmeier', 'Karl „Charly“ Schulze', 0
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id=p.id AND pp.name='Dieter Pottmeier');

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Martinus Förster', 'Tizian von Bumhold', 1
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id=p.id AND pp.name='Martinus Förster');

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Monika Schmitz', 'Berta Backes', 2
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id=p.id AND pp.name='Monika Schmitz');

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Toni Engelmeier', 'Heinz Backes', 3
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id=p.id AND pp.name='Toni Engelmeier');

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Madeleine Förster', 'Lilli Backes', 4
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id=p.id AND pp.name='Madeleine Förster');

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Manuela Stressler', 'Verena Trenner', 5
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id=p.id AND pp.name='Manuela Stressler');

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Manuela Brüning', 'Elvira von Bumholdt', 6
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id=p.id AND pp.name='Manuela Brüning');

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Marlies Köthenbürger', 'Constanze Schulze', 7
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id=p.id AND pp.name='Marlies Köthenbürger');

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Mathieu Kößmeier', 'Jens „Päckchen“ Stempel', 8
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_players pp WHERE pp.play_id=p.id AND pp.name='Mathieu Kößmeier');

-- Team
INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Regina Zimmer', 'Regie', 0
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id=p.id AND c.name='Regina Zimmer' AND c.role_name='Regie');

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Birgit Wilmes', 'Souffleuse', 1
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id=p.id AND c.name='Birgit Wilmes');

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Stefanie Manshardt', 'Souffleuse', 2
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id=p.id AND c.name='Stefanie Manshardt');

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Agnes Protte', 'Requisiten', 3
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id=p.id AND c.name='Agnes Protte');

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Meinolf Berkemeier', 'Bühnenbau', 4
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id=p.id AND c.name='Meinolf Berkemeier');

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Dirk Bertelsmeier', 'Bühnenbau', 5
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id=p.id AND c.name='Dirk Bertelsmeier');

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Ferdi Remmert', 'Bühnenbau', 6
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id=p.id AND c.name='Ferdi Remmert');

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Georg Lütkewitte', 'Technik', 7
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id=p.id AND c.name='Georg Lütkewitte');

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Christian Manshardt', 'Technik', 8
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id=p.id AND c.name='Christian Manshardt');

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Josef Kirchhelle', 'Organisation', 9
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id=p.id AND c.name='Josef Kirchhelle');

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Ludger Schalk', 'Organisation', 10
FROM plays p WHERE p.slug='maenner-im-herbst-2015'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c WHERE c.play_id=p.id AND c.name='Ludger Schalk');


-- ===== FIX 2: Schreibweisen vereinheitlichen (nur dort, wo sie echt Tippfehler sind) =====
UPDATE play_contributors
SET name='Georg Lütkewitte'
WHERE name='Georg Lütkewittte';

UPDATE play_players
SET role_name='Winfried Schief'
WHERE role_name='Winfreid Schief';

UPDATE play_players
SET name='Thorsten Höber'
WHERE name='Torsten Höber';

UPDATE play_players
SET name='Monika Schmitz'
WHERE name='Moni Schmitz';

UPDATE play_players
SET name='Manuela Stressler'
WHERE name IN ('Manuel Stressler','Manuela Streßler');

UPDATE play_players
SET name='Madeleine Förster'
WHERE name='Madeline Förster';

UPDATE play_contributors
SET name='Katharina Schmidt'
WHERE name='Katharina Schmid' AND play_id IN (SELECT id FROM plays WHERE slug='seniorenrennen-2018');

UPDATE play_players
SET name='Reinhard Zufacher'
WHERE name='Rainhard Zufacher';


-- === 2025: Ein Haschkeks macht noch keinen Sommer ===========================
-- Import für D1 (remote execute friendly): keine BEGIN/COMMIT/PRAGMA
-- Idempotent: INSERT OR IGNORE + NOT EXISTS, "current" wird sauber gesetzt

-- 1) Stück anlegen (falls noch nicht da)
INSERT OR IGNORE INTO plays
  (slug, year, title, subtitle, sub_subtitle, summary, hero_image, is_current)
VALUES
  ('ein-haschkeks-macht-noch-keinen-sommer-2025',
   2025,
   'Ein Haschkeks macht noch keinen Sommer',
   'Eine Komödie mit 3 Akten
von Jennifer Hülser',
   '',
   'Das Neue Stück des Lippeburg Theaters lautet „Ein Haschkeks – macht noch keinen Sommer“. Es ist eine Komödie in drei Akten aus der Feder von Jennifer Hülser. Zum Inhalt kann schon so viel verraten werden:

Bernhard und Marion fahren seit vielen Jahren auf „Ihren“ Campingplatz. Marion erzählt ihrer Mutter Carmen gerne von diesem Fünf Sterne-Camping und dass es hier so schön wie an der Côte d`Azur ist. Dies wird zum Problem, als ihre Mutter auf spontanen Besuch kommt. Da heißt es, alles muss stimmen. Wären da nicht Senta, Natascha und Tjark, die neben dem Campingplatz in Form von Wildcampens Zeit in der freien Natur genießen möchten und bei Yoga, Meditation und dem ein oder anderen Haschkeks entspannen wollen. Dies ist Marion natürlich ein Dorn im Auge, denn pünktlich um 15:00 Uhr gibt es jeden Nachmittag Käsekuchen. Bernhard hasst diesen eigentlich und ist auch sonst ziemlich genervt von seiner Frau, hat aber noch keinen Weg gefunden, etwas daran zu ändern. Sebastian Möller-Latuschke, der Platzvorsteher, hingegen schlägt sich mit der Naturschützerin Florentine herum, die vehement dafür sorgen will, dass mit dem Campen Schluss ist. Schließlich gilt es, die seltene Art der Waldameise zu schützen. Und dann geht es rund auf dem friedlichen Campingplatz, zwischen Käsekuchen, Haschkeksen und beißenden Ameisen und dem Wahren von Schein und Sein.

Bei diesem Stück wird erstmals Dieter Pottmeier Regie führen. Er kann sich hierbei auf das bewährte Team auf und hinter der Bühne verlassen.
Mit Ingrid Lichtenauer werden die Zuschauer ein neues Gesicht im Team des Lippeburg Theaters zu sehen bekommen. Wer auch einmal in das Theaterfeeling hinein schnuppern möchte kann gerne nach Absprache mit Regina Zimmer jeden Montag und Donnerstag bei den Proben im Bürgerhaus vorbeischauen.',
   NULL,
   1
  );

-- 2) "Current" konsistent setzen (genau EIN aktuelles Stück)
UPDATE plays SET is_current = 0;
UPDATE plays SET is_current = 1
WHERE slug = 'ein-haschkeks-macht-noch-keinen-sommer-2025';

-- 3) Besetzung (Spieler:innen)
INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Dieter Pottmeier', 'Bernhard Ellebrand', 0
FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (
    SELECT 1 FROM play_players pp
    WHERE pp.play_id = p.id AND pp.name='Dieter Pottmeier'
      AND pp.role_name='Bernhard Ellebrand' AND pp.sort_idx=0
  );

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Marleen Rösen', 'Marion Ellebrand', 1
FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (
    SELECT 1 FROM play_players pp
    WHERE pp.play_id = p.id AND pp.name='Marleen Rösen'
      AND pp.role_name='Marion Ellebrand' AND pp.sort_idx=1
  );

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Madeline Förster', 'Senta Müller', 2
FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (
    SELECT 1 FROM play_players pp
    WHERE pp.play_id = p.id AND pp.name='Madeline Förster'
      AND pp.role_name='Senta Müller' AND pp.sort_idx=2
  );

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Manuela Puls', 'Dr. Natascha Kraschnikow', 3
FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (
    SELECT 1 FROM play_players pp
    WHERE pp.play_id = p.id AND pp.name='Manuela Puls'
      AND pp.role_name='Dr. Natascha Kraschnikow' AND pp.sort_idx=3
  );

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Frank Wolfhagen', 'Dr. Tjark Sommereisen', 4
FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (
    SELECT 1 FROM play_players pp
    WHERE pp.play_id = p.id AND pp.name='Frank Wolfhagen'
      AND pp.role_name='Dr. Tjark Sommereisen' AND pp.sort_idx=4
  );

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Martinus Förster', 'Sebastian Möller-Latuschke', 5
FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (
    SELECT 1 FROM play_players pp
    WHERE pp.play_id = p.id AND pp.name='Martinus Förster'
      AND pp.role_name='Sebastian Möller-Latuschke' AND pp.sort_idx=5
  );

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Monika Schmitz', 'Carmen von Leierhofen', 6
FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (
    SELECT 1 FROM play_players pp
    WHERE pp.play_id = p.id AND pp.name='Monika Schmitz'
      AND pp.role_name='Carmen von Leierhofen' AND pp.sort_idx=6
  );

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Svea Puls', 'Florentine Fuchs', 7
FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (
    SELECT 1 FROM play_players pp
    WHERE pp.play_id = p.id AND pp.name='Svea Puls'
      AND pp.role_name='Florentine Fuchs' AND pp.sort_idx=7
  );

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Ingrid Lichtenauer', 'Inge Erpenteich', 8
FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (
    SELECT 1 FROM play_players pp
    WHERE pp.play_id = p.id AND pp.name='Ingrid Lichtenauer'
      AND pp.role_name='Inge Erpenteich' AND pp.sort_idx=8
  );

INSERT INTO play_players (play_id, name, role_name, sort_idx)
SELECT p.id, 'Ingrid Lichtenauer', 'Rosi Meyer', 9
FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (
    SELECT 1 FROM play_players pp
    WHERE pp.play_id = p.id AND pp.name='Ingrid Lichtenauer'
      AND pp.role_name='Rosi Meyer' AND pp.sort_idx=9
  );

-- 4) Team hinter der Bühne (Contributors)
INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Dieter Pottmeier', 'Regie', 0 FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c
                  WHERE c.play_id=p.id AND c.name='Dieter Pottmeier'
                    AND c.role_name='Regie' AND c.sort_idx=0);

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Regina Zimmer', 'Maske', 1 FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c
                  WHERE c.play_id=p.id AND c.name='Regina Zimmer'
                    AND c.role_name='Maske' AND c.sort_idx=1);

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Nina Berkemeier', 'Souffleuse', 2 FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c
                  WHERE c.play_id=p.id AND c.name='Nina Berkemeier'
                    AND c.role_name='Souffleuse' AND c.sort_idx=2);

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Dirk Bertelsmeier', 'Bühnenbau', 3 FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c
                  WHERE c.play_id=p.id AND c.name='Dirk Bertelsmeier'
                    AND c.role_name='Bühnenbau' AND c.sort_idx=3);

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Meinolf Berkemeier', 'Bühnenbau', 4 FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c
                  WHERE c.play_id=p.id AND c.name='Meinolf Berkemeier'
                    AND c.role_name='Bühnenbau' AND c.sort_idx=4);

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Ferdi Remmert', 'Bühnenbau', 5 FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c
                  WHERE c.play_id=p.id AND c.name='Ferdi Remmert'
                    AND c.role_name='Bühnenbau' AND c.sort_idx=5);

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Reinhild Berkemeier', 'Küche', 6 FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c
                  WHERE c.play_id=p.id AND c.name='Reinhild Berkemeier'
                    AND c.role_name='Küche' AND c.sort_idx=6);

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Thomas Bade', 'Technik', 7 FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c
                  WHERE c.play_id=p.id AND c.name='Thomas Bade'
                    AND c.role_name='Technik' AND c.sort_idx=7);

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Ludger Schalk', 'Organisation', 8 FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c
                  WHERE c.play_id=p.id AND c.name='Ludger Schalk'
                    AND c.role_name='Organisation' AND c.sort_idx=8);

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Dieter Protte', 'Organisation', 9 FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c
                  WHERE c.play_id=p.id AND c.name='Dieter Protte'
                    AND c.role_name='Organisation' AND c.sort_idx=9);

INSERT INTO play_contributors (play_id, name, role_name, sort_idx)
SELECT p.id, 'Regina Zimmer', 'Organisation', 10 FROM plays p
WHERE p.slug='ein-haschkeks-macht-noch-keinen-sommer-2025'
  AND NOT EXISTS (SELECT 1 FROM play_contributors c
                  WHERE c.play_id=p.id AND c.name='Regina Zimmer'
                    AND c.role_name='Organisation' AND c.sort_idx=10);
-- ===========================================================================
-- Tabelle, falls noch nicht vorhanden
CREATE TABLE IF NOT EXISTS play_showtimes (
  id         INTEGER PRIMARY KEY AUTOINCREMENT,
  play_id    INTEGER NOT NULL REFERENCES plays(id) ON DELETE CASCADE,
  label      TEXT    NOT NULL,
  event_date TEXT    NOT NULL,  -- YYYY-MM-DD
  event_time TEXT    NOT NULL,  -- HH:MM
  note       TEXT,
  sort_idx   INTEGER NOT NULL
);

-- 2025er-Termine löschen
DELETE FROM play_showtimes
WHERE play_id IN (SELECT id FROM plays WHERE year = 2025);

-- Termine einfügen (ohne VALUES, nur ein kleiner UNION-Block)
WITH pid AS (SELECT id AS play_id FROM plays WHERE year = 2025)
INSERT INTO play_showtimes (play_id, label, event_date, event_time, note, sort_idx)
SELECT pid.play_id, v.label, v.event_date, v.event_time, v.note, v.sort_idx
FROM pid
JOIN (
  SELECT 'Generalprobe'  AS label, '2025-03-29' AS event_date, '15:30' AS event_time, NULL             AS note, 10 AS sort_idx
  UNION ALL SELECT 'Premiere',      '2025-03-30',               '14:30',              'Theaterkaffee',       20
  UNION ALL SELECT 'Premiere',      '2025-03-30',               '16:00',              'Aufführung',          21
  UNION ALL SELECT '1. Aufführung', '2025-04-05',               '19:30',              'Aufführung',          30
  UNION ALL SELECT '2. Aufführung', '2025-04-06',               '14:30',              'Theaterkaffee',       40
  UNION ALL SELECT '2. Aufführung', '2025-04-06',               '16:00',              'Aufführung',          41
  UNION ALL SELECT '3. Aufführung', '2025-04-12',               '19:30',              'Aufführung',          50
  UNION ALL SELECT '4. Aufführung', '2025-04-13',               '14:30',              'Theaterkaffee',       60
  UNION ALL SELECT '4. Aufführung', '2025-04-13',               '16:00',              'Aufführung',          61
) AS v;


-- -- 2025er-Mitwirkende löschen
-- DELETE FROM play_contributors
-- WHERE play_id IN (SELECT id FROM plays WHERE year = 2025);

-- WITH pid AS (SELECT id AS play_id FROM plays WHERE year = 2025)
-- INSERT INTO play_contributors (play_id, name, role)
-- SELECT pid.play_id, v.name, v.role
-- FROM pid
-- JOIN (
--   SELECT 'Dieter Pottmeier' AS name, 'Bernhard Ellebrand' AS role
--   UNION ALL SELECT 'Marleen Roesen','Marion Ellebrand'
--   UNION ALL SELECT 'Madeline Förster','Senta Müller'
--   UNION ALL SELECT 'Manuela Puls','Dr. Natascha Kraschnikow'
--   UNION ALL SELECT 'Frank Wolfhagen','Dr. Tjark Sommereisen'
--   UNION ALL SELECT 'Martinus Förster','Sebastian Möller-Latuschke'
--   UNION ALL SELECT 'Monika Schmitz','Carmen von Leierhofen'
--   UNION ALL SELECT 'Svea Puls','Florentine Fuchs'
--   UNION ALL SELECT 'Ingrid Lichtenauer','Inge Erpenteich'
--   UNION ALL SELECT 'Ingrid Lichtenauer','Rosi Meyer'
--   UNION ALL SELECT 'Dirk Bertelsmeier, Meinolf Berkemeier, Ferdi Remmert','Bühnenbau'
--   UNION ALL SELECT 'Reinhild Berkemeier','Küche'
--   UNION ALL SELECT 'Thomas Bade','Technik'
--   UNION ALL SELECT 'Dieter Pottmeier','Regie'
--   UNION ALL SELECT 'Regina Zimmer','Maske'
--   UNION ALL SELECT 'Nina Berkemeier','Souffleuse'
--   UNION ALL SELECT 'Ludger Schalk, Dieter Protte, Regina Zimmer','Organisation'
-- ) AS v;