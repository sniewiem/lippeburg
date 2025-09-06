
// import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "../components/ui/card";
import { useQuery } from '@tanstack/react-query';
import { getPlays, listImagesByPrefix } from '../api';
// import { Link } from "react-router-dom";
// import { Play } from "lucide-react";

const Chronik = () => {
  function PlaysList() {
    const { data, isLoading, error } = useQuery({ queryKey: ['plays'], queryFn: getPlays });
    if (isLoading) return <p>Lädt…</p>;
    if (error) return <p>Fehler</p>;

    return (
      <ul className="grid gap-4">
        {data?.map((p: any) => (
          <li key={p.id} className="rounded-xl border p-4">
            <div className="text-lg font-semibold">{p.title}</div>
            {p.hero_image && <img src={p.hero_image} className="mt-2 rounded-lg" alt={p.title} />}
          </li>
        ))}
      </ul>
    );
  }
  function PlayGallery({ slug }: { slug: string }) {
    const prefix = `images/${slug}/`; // dein Ordner-Konzept
    const { data } = useQuery({ queryKey: ['imgs', prefix], queryFn: () => listImagesByPrefix(prefix) });
    if (!data) return null;
    return (
      <div className="grid grid-cols-2 md:grid-cols-3 gap-3 mt-4">
        {data?.map((img: any) => (
          <img key={img.key} src={img.url} alt="" className="rounded-xl" />
        ))}
      </div>
    );
  }



  return (
    <div className="min-h-screen py-16 px-4">
      <div className="max-w-4xl mx-auto">
        <div className="text-center mb-12">
          <h1 className="text-4xl font-bold mb-4 font-playfair">Chronik</h1>
          <p className="text-lg text-muted-foreground">
            Eine Reise durch unsere Theatergeschichte
          </p>
        </div>

        <div className="relative flex flex-col gap-20 ">
          {/* Timeline line */}
          <div className="absolute flex flex-col gap-20 left-8 top-0 bottom-0 w-0.5 bg-border" />
          
          <div className="space-y-12">
            {PlaysList()}
          </div>

          <div className="mt-12">
            {PlayGallery({ slug: 'maennergrippe-2024' })}
          </div>
        </div>
      </div>
    </div>
  );
};

export default Chronik;
