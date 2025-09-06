import { useParams, Link } from "react-router-dom";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "../components/ui/card";
import { Carousel, CarouselContent, CarouselItem, CarouselNext, CarouselPrevious } from "../components/ui/carousel";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "../components/ui/table";
import { getPlays, listImagesByPrefix } from "../api";
import { ArrowLeft } from "lucide-react";

import { useEffect, useState } from "react";

type Player = {
  name: string;
  role: string;
};

type Contributor = {
  name: string;
  role: string;
};

type Play = {
  id: string;
  slug: string;
  year: string;
  isCurrentPlay?: boolean;
  title: string;
  subtitle?: string;
  subSubtitle?: string;
  summary?: string;
  players: Player[];
  contributors: Contributor[];
};

const PlayDetail = () => {
  const [plays, setPlays] = useState<Play[]>([]);
  const { id } = useParams();
  const play = plays.find(p => p.id === id);
  const [images, setImages] = useState<string[]>([]);

  // Lade Stückliste einmal
  useEffect(() => {
    getPlays().then(setPlays).catch(() => setPlays([]));
  }, []);

  // Lade Bilder erst, wenn play verfügbar ist
  useEffect(() => {
    if (!play?.slug) {
      setImages([]);
      return;
    }
    listImagesByPrefix(`images/${play.slug}/`)
      .then((imgs: any[]) => {
        setImages(imgs.map((img: any) => img.url));
      })
      .catch(() => setImages([]));
  }, [play?.slug]);

  if (!play) {
    return (
      <div className="min-h-screen py-16 px-4 flex items-center justify-center">
        <div className="text-center">
          <h1 className="text-4xl font-bold mb-4">Stück nicht gefunden</h1>
          <p className="text-muted-foreground mb-8">Das gewünschte Theaterstück konnte nicht gefunden werden.</p>
          <Link to="/chronik" className="inline-block bg-slate-100 px-4 py-2 rounded">Zurück zur Chronik</Link>
        </div>
      </div>
    );
  }

  return (
    <div className="min-h-screen py-16 px-4">
      <div className="max-w-6xl mx-auto">
        {/* Back Button */}
        <div className="mb-8">
          <Link to="/chronik" className="flex items-center gap-2">
            <ArrowLeft className="h-4 w-4" />
            Zurück zur Chronik
          </Link>
        </div>

        {/* Image Carousel */}
        <div className="mb-12">
          {images.length > 0 ? (
            <Carousel className="w-full max-w-4xl mx-auto">
              <CarouselContent>
                {images.map((image, index) => (
                  <CarouselItem key={index}>
                    <div className="p-1">
                      <div
                        className="h-96 bg-cover bg-center rounded-lg"
                        style={{ backgroundImage: `url(${image})` }}
                      />
                    </div>
                  </CarouselItem>
                ))}
              </CarouselContent>
              <CarouselPrevious />
              <CarouselNext />
            </Carousel>
          ) : (
            <div className="w-full max-w-4xl mx-auto h-96 flex items-center justify-center bg-muted rounded-lg">
              <span className="text-muted-foreground">Keine Bilder vorhanden</span>
            </div>
          )}
        </div>

        {/* Play Information */}
        <div className="mb-12">
          <div className="text-center mb-8">
            <span className="mb-4">{play.year}</span>
            {play.isCurrentPlay && <span className="ml-2">Aktuell</span>}
            <h1 className="text-5xl font-bold mb-4 font-playfair">{play.title}</h1>
            {play.subtitle && <p className="text-2xl text-muted-foreground mb-2">{play.subtitle}</p>}
            {play.subSubtitle && <p className="text-lg text-muted-foreground">{play.subSubtitle}</p>}
          </div>

          <Card>
            <CardHeader>
              <CardTitle className="text-2xl">Zusammenfassung</CardTitle>
            </CardHeader>
            <CardContent>
              <p className="text-muted-foreground">
                {play.summary ?? "Keine Zusammenfassung verfügbar."}
              </p>
            </CardContent>
          </Card>

          {/* Cast and Crew */}
          <div className="grid md:grid-cols-2 gap-8 mt-8">
            {/* Actors */}
            <Card>
              <CardHeader>
                <CardTitle className="text-2xl">Besetzung</CardTitle>
                <CardDescription>Die Schauspieler unseres Stücks</CardDescription>
              </CardHeader>
              <CardContent>
                <Table>
                  <TableHeader>
                    <TableRow>
                      <TableHead>Name</TableHead>
                      <TableHead>Rolle</TableHead>
                    </TableRow>
                  </TableHeader>
                  <TableBody>
                    {play.players.map((player, index) => (
                      <TableRow key={index}>
                        <TableCell className="font-medium">{player.name}</TableCell>
                        <TableCell>{player.role}</TableCell>
                      </TableRow>
                    ))}
                  </TableBody>
                </Table>
              </CardContent>
            </Card>

            {/* Contributors */}
            <Card>
              <CardHeader>
                <CardTitle className="text-2xl">Team</CardTitle>
                <CardDescription>Die Menschen hinter den Kulissen</CardDescription>
              </CardHeader>
              <CardContent>
                <Table>
                  <TableHeader>
                    <TableRow>
                      <TableHead>Name</TableHead>
                      <TableHead>Position</TableHead>
                    </TableRow>
                  </TableHeader>
                  <TableBody>
                    {play.contributors.map((contributor, index) => (
                      <TableRow key={index}>
                        <TableCell className="font-medium">{contributor.name}</TableCell>
                        <TableCell>{contributor.role}</TableCell>
                      </TableRow>
                    ))}
                  </TableBody>
                </Table>
              </CardContent>
            </Card>
          </div>

          {/* Action Buttons */}
          <div className="flex justify-center gap-4 mt-12">
            {play.isCurrentPlay && (
              <Link to="/tickets" className="bg-theater-gold text-theater-dark-purple px-4 py-2 rounded hover:bg-theater-gold/90">
                Tickets buchen
              </Link>
            )}
            <Link to="/chronik" className="px-4 py-2 rounded border">
              Alle Stücke ansehen
            </Link>
          </div>
        </div>
      </div>
    </div>
  );
};

export default PlayDetail;
