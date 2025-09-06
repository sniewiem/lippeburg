
import { Card, CardContent, CardDescription, CardTitle } from "../components/ui/card";
import { Accordion } from "../components/ui/accordion";
import { getcurrentPlay, getPlays, listImages } from "../api";
import { Link } from "react-router-dom";
import { useEffect, useMemo, useState } from "react";
import { backupPlays } from "../api";
// import { Calendar, Clock } from "lucide-react";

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

const SlotCell = ({ slot }: { slot?: { starts_at?: string; kind?: string; note?: string | null } }) => (
  <td className="p-4">
    {slot ? (
      <div>
        <div className="font-medium">{slot.starts_at?.slice(11, 16)}</div>
        <div className="text-sm text-muted-foreground">{slot.kind}</div>
        {slot.note ? (
          <div className="text-xs text-muted-foreground/80">{slot.note}</div>
        ) : null}
      </div>
    ) : (
      <span className="text-muted-foreground">—</span>
    )}
  </td>
);

interface PerformanceItem {
  starts_at?: string;
  note?: string;
}

interface Performance {
  venue: any;
  label: string;
  day: string;
  items: PerformanceItem[];
}

const Index = () => {
  const [otherPlays, setOtherPlays] = useState<any[]>([]);
  const [currentPlay, setCurrentPlay] = useState<any>(null);
  const [imageKeys, setImageKeys] = useState<string[]>([]); // ["Ordner/Datei.jpg", ...]
  const [currentSlide, setCurrentSlide] = useState(0);
  
  // 1) Bilder einmalig holen
  useEffect(() => {
    (async () => {
      const [plays, curr, keys] = await Promise.all([
        getPlays(),
        getcurrentPlay(),
        listImages(),
      ]);

      setOtherPlays(plays.filter((p: any) => !p.is_current));
      if (!curr) setCurrentPlay(plays[0]);
      else setCurrentPlay(curr);

      console.log(currentPlay);

      if (import.meta.env.DEV) {
        setCurrentPlay(backupPlays[0]);
        setOtherPlays(backupPlays);
      }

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



  const nextSlide = () => {
    setCurrentSlide((prev) => (prev + 1) % otherPlays.length);
  };

  const prevSlide = () => {
    setCurrentSlide((prev) => (prev - 1 + otherPlays.length) % otherPlays.length);
  };

  return (
    <div className="min-h-screen">
      {/* Hero Section */}
      <section className="relative h-[80vh] flex items-center justify-center overflow-hidden">
        <div 
          className="absolute inset-0 bg-cover bg-center bg-no-repeat"
          style={{ backgroundImage: `url(api/images/file?key=hero_images/Hero_02.png)` }}
        />

        <div className="absolute inset-0 bg-black/60" />
        <img
          src="/Lippeburgtheater-Hero-Ticket.png"
          alt="Theater Gruppe Boke Ticket"
          className="absolute -top-1 left-0 m-6 w-[450px] z-20 -rotate-25"
          style={{ objectFit: "contain" }}
        />
        <img
          src="/boke-logo.png"
          alt="Theater Gruppe Boke Ticket"
          className="absolute bottom-15 right-[290px] m-6 w-[82px] z-20"
          style={{ objectFit: "contain" }}
        />
        <div className="relative z-10 text-center text-white max-w-4xl mx-auto px-4">
          <span className="mb-4 bg-theater-gold text-theater-dark-purple hover:bg-theater-gold/90">
            Aktuelles Stück {currentPlay?.year}
          </span>
          <h1 className="text-5xl md:text-7xl font-bold mb-6 font-playfair leading-tight">
            {currentPlay?.title}
          </h1>
          <p className="text-xl md:text-2xl mb-8 opacity-90 font-light">
            {currentPlay?.subtitle}
          </p>
          <div className="flex flex-col sm:flex-row gap-4 justify-center">
            <button className="bg-theater-gold text-theater-dark-purple hover:bg-theater-gold/90">
              <Link to="/tickets">Tickets buchen</Link>
            </button>
          </div>
        </div>
      </section>

      {/* Play Summary */}
      <section className="py-16 px-4 ">
        <div className="max-w-4xl mx-auto flex flex-col gap-8">
          {/* Summary */}
          <Accordion
            summary={<span>Unser Akutelles Stück {currentPlay?.year ?? backupPlays[0].year}</span>}
            defaultOpen
          > 
            <div className="flex flex-col items-center">
                <h2 className="text-4xl font-bold text-center mb-2 font-playfair">{backupPlays[0].title}</h2>
                <p className="text-lg text-muted-foreground font-[600] mb-2">{currentPlay?.subtitle ?? backupPlays[0].subtitle}</p>
                <hr className="my-4 w-[200px] border-t border-muted-foreground/30" />
                <p className="text-muted-foreground mb-2">{currentPlay?.subSubtitle ?? backupPlays[0].sub_subtitle}</p>
              </div>
            <div className="grid gap-2 items-start">
              <div className="columns-1 md:columns-2 gap-8 text-lg text-left leading-relaxed">
                {(currentPlay?.summary ?? backupPlays[0].summary)
                  .split('\n')
                  .map((line: string, idx: number) => (
                    <p key={idx}>{line}</p>
                  ))}
                <div className="mt-8 break-words">
                  <p>Regina Zimmer<br />
                  Tel. 0151/56123772<br />
                  E-Mail: regina.zimmer@t-online.de</p>
                  <p className="font-bold mt-4">
                    Der Kartenvorverkauf findet am Sonntag, dem 09.03.2025, von 11.15 Uhr bis 12.00 Uhr in Boke im Pfarrheim statt.<br /><br />
                    Der reguläre Verkauf startet ab Dienstag 11.03.2025 in:<br /><br />
                    Reginas Haarstudio<br />
                    Paradiesstr. 11<br />
                    Tel. 05250 5858
                  </p>
                </div>
              </div>
            </div>
          </Accordion>
        
          {/* Players & Contributors Table */}
          <Accordion summary={<span>Mitwirkende</span>}>
            <div className="overflow-x-auto">
              <table className="w-full">
                <thead>
                  <tr className="border-b">
                    <th className="text-left p-2 font-semibold">Rolle</th>
                    <th className="text-left p-2 font-semibold">Name</th>
                  </tr>
                </thead>
                <tbody>
                  {currentPlay?.contributors?.map((c: { role_name: string; name: string }, idx: number) => (
                    <tr key={idx} className="border-b">
                      <td className="p-2">{c.role_name}</td>
                      <td className="p-2">{c.name}</td>
                    </tr>
                  ))}
                  {(!currentPlay?.contributors || currentPlay.contributors.length === 0) && (
                    <tr>
                      <td className="p-2" colSpan={2}>Keine Mitwirkenden gefunden.</td>
                    </tr>
                  )}
                </tbody>
              </table>
            </div>
          </Accordion>

           {/* Performancce Table */}
          <Accordion summary={<span>Spielzeiten</span>}>
            <div className="overflow-x-auto">
              <table className="w-full">
                <thead>
                  <tr className="border-b">
                    <th className="p-4 text-left">Vorstellung</th>
                    <th className="p-4 text-left">Tag</th>
                    <th className="p-4 text-left"></th>
                    <th className="p-4 text-left"></th>
                  </tr>
                </thead>
                <tbody>
                  {currentPlay?.performances?.length > 0 ? (
                    currentPlay.performances.map((perf: Performance, idx: number) => (
                      <tr key={idx} className="border-b hover:bg-muted/50 transition-colors">
                        <td className="p-4">
                          <span>{perf.label}</span>
                          {perf.venue ? (
                            <div className="text-xs text-muted-foreground">{perf.venue}</div>
                          ) : null}
                        </td>
                        <td className="p-4">{perf.day}</td>
                        <SlotCell slot={perf.items?.[0]} />
                        <SlotCell slot={perf.items?.[1]} />
                      </tr>
                    ))
                  ) : (
                    <tr>
                      <td className="p-4" colSpan={4}>
                        Keine Spielzeiten gefunden.
                      </td>
                    </tr>
                  )}
                </tbody>
              </table>
            </div>
          </Accordion>
        </div>
      </section>

      {/* Other Plays Carousel */}
      <section className="py-16 px-4">
        <div className="max-w-6xl mx-auto">
          <h2 className="text-3xl font-bold text-center mb-</tr>12 font-playfair">Weitere Stücke</h2>
          <div className="relative">
            <div className="overflow-hidden rounded-lg">
              <div 
                className="flex transition-transform duration-500 ease-in-out"
                style={{ transform: `translateX(-${currentSlide * 100}%)` }}
              >
                {otherPlays?.map((play) => {
                  const folder = Object.keys(imagesByFolder).find(
                    f => normalizeTitle(f) === normalizeTitle(play.title)
                  );
                  const coverKey = folder ? imagesByFolder[folder][0] : undefined;
                  const coverUrl = coverKey ? keyToPublicUrl(coverKey) : undefined;
                  return (
                    <div key={play.id} className="w-full flex-shrink-0">
                    <Card className="mx-2">
                      <div className="grid md:grid-cols-2 gap-6">
                        <div 
                          className="h-64 md:h-96 bg-cover bg-center rounded-l-lg"
                          style={{ backgroundImage: `url(${coverUrl})` }}
                        />
                        <CardContent className="p-6 flex flex-col justify-center">
                          <span className="w-fit mb-4">{play.year}</span>
                          <CardTitle className="text-2xl mb-3 font-playfair">{play.title}</CardTitle>
                          <CardDescription className="text-lg mb-4">{play.subtitle}</CardDescription>
                          <p className="text-muted-foreground mb-6 line-clamp-4">{play?.summary}</p>
                          <button className="w-fit">
                            <Link to="/chronik">Mehr Details</Link>
                          </button>
                        </CardContent>
                      </div>
                    </Card>
                  </div>
                  );
                })}
              </div>
            </div>
            
            {/* Navigation Buttons */}
            <button
              className="absolute left-4 top-1/2 transform -translate-y-1/2 bg-background/80 hover:bg-background"
              onClick={prevSlide}
            >
              ←
            </button>
            <button
              className="absolute right-4 top-1/2 transform -translate-y-1/2 bg-background/80 hover:bg-background"
              onClick={nextSlide}
            >
              →
            </button>
          </div>
          
          {/* Dots Indicator */}
          <div className="flex justify-center mt-6 gap-2">
            {otherPlays.map((_, index) => (
              <button
                key={index}
                className={`w-3 h-3 rounded-full transition-colors ${
                  index === currentSlide ? 'bg-primary' : 'bg-muted-foreground/30'
                }`}
                onClick={() => setCurrentSlide(index)}
              />
            ))}
          </div>
        </div>
      </section>
    
      {/* Sozial Media */}
      <section className="py-16 px-4">

      </section>
    
    </div>
  );
};

export default Index;
