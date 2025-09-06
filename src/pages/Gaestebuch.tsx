
import { useState } from "react";
// import { Button } from "@/components/ui/button";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "../components/ui/card";
// import { Input } from "@/components/ui/input";
// import { Textarea } from "@/components/ui/textarea";
// import { Badge } from "@/components/ui/badge";
import { toast } from "../hooks/use-toast";

interface Comment {
  id: string;
  name: string;
  date: string;
  text: string;
  rating: number;
}

const initialComments: Comment[] = [
  {
    id: "1",
    name: "Maria S.",
    date: "15. März 2024",
    text: "Fantastische Aufführung! Die Schauspieler haben uns zum Lachen gebracht und gleichzeitig zum Nachdenken angeregt. Besonders die Darstellung der Männergrippe war herrlich übertrieben und doch so realistisch!",
    rating: 5,
  },
  {
    id: "2",
    name: "Klaus M.",
    date: "16. März 2024",
    text: "Ein wundervoller Theaterabend! Das Bühnenbild war beeindruckend und die schauspielerischen Leistungen waren durchweg überzeugend. Wir kommen gerne wieder!",
    rating: 5,
  },
  {
    id: "3",
    name: "Petra K.",
    date: "17. März 2024",
    text: "Sehr unterhaltsam und kurzweilig. Die Komödie hat genau den richtigen Ton getroffen. Perfekt für einen entspannten Sonntagsabend!",
    rating: 4,
  },
  {
    id: "4",
    name: "Thomas W.",
    date: "22. März 2024",
    text: "Großartiges Theater! Die Chemie zwischen den Schauspielern war spürbar und die Dialoge waren witzig und authentisch. Sehr empfehlenswert!",
    rating: 5,
  },
];

const Gaestebuch = () => {
  const [comments, setComments] = useState<Comment[]>(initialComments);
  const [formData, setFormData] = useState({
    name: "",
    text: "",
    rating: 5,
  });

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    
    if (!formData.name.trim() || !formData.text.trim()) {
      toast({
        title: "Fehler",
        description: "Bitte füllen Sie alle Felder aus.",
        variant: "destructive",
      });
      return;
    }

    const newComment: Comment = {
      id: Date.now().toString(),
      name: formData.name,
      date: new Date().toLocaleDateString("de-DE"),
      text: formData.text,
      rating: formData.rating,
    };

    setComments([newComment, ...comments]);
    setFormData({ name: "", text: "", rating: 5 });
    
    toast({
      title: "Vielen Dank!",
      description: "Ihr Kommentar wurde erfolgreich hinzugefügt.",
    });
  };

  const renderStars = (rating: number) => {
    return "★".repeat(rating) + "☆".repeat(5 - rating);
  };

  return (
    <div className="min-h-screen py-16 px-4">
      <div className="max-w-4xl mx-auto">
        <div className="text-center mb-12">
          <h1 className="text-4xl font-bold mb-4 font-playfair">Gästebuch</h1>
          <p className="text-lg text-muted-foreground">
            Teilen Sie Ihre Erfahrungen mit uns und anderen Theaterliebhabern
          </p>
        </div>

        {/* Comment Form */}
        <Card className="mb-12">
          <CardHeader>
            <CardTitle>Einen Kommentar hinterlassen</CardTitle>
            <CardDescription>
              Wie hat Ihnen unsere Aufführung gefallen?
            </CardDescription>
          </CardHeader>
          <CardContent>
            <form onSubmit={handleSubmit} className="space-y-6">
              <div className="grid sm:grid-cols-2 gap-4">
                <div>
                  <label htmlFor="name" className="block text-sm font-medium mb-2">
                    Name
                  </label>
                  <input
                    id="name"
                    value={formData.name}
                    onChange={(e) => setFormData({ ...formData, name: e.target.value })}
                    placeholder="Ihr Name"
                    required
                  />
                </div>
                <div>
                  <label htmlFor="rating" className="block text-sm font-medium mb-2">
                    Bewertung
                  </label>
                  <select
                    id="rating"
                    value={formData.rating}
                    onChange={(e) => setFormData({ ...formData, rating: parseInt(e.target.value) })}
                    className="w-full p-2 border border-input bg-background rounded-md"
                  >
                    <option value={5}>★★★★★ Ausgezeichnet</option>
                    <option value={4}>★★★★☆ Sehr gut</option>
                    <option value={3}>★★★☆☆ Gut</option>
                    <option value={2}>★★☆☆☆ Okay</option>
                    <option value={1}>★☆☆☆☆ Schlecht</option>
                  </select>
                </div>
              </div>
              <div>
                <label htmlFor="text" className="block text-sm font-medium mb-2">
                  Kommentar
                </label>
                <textarea
                  id="text"
                  value={formData.text}
                  onChange={(e) => setFormData({ ...formData, text: e.target.value })}
                  placeholder="Teilen Sie Ihre Gedanken und Eindrücke mit uns..."
                  rows={4}
                  required
                />
              </div>
              <button type="submit" className="w-full sm:w-auto">
                Kommentar abschicken
              </button>
            </form>
          </CardContent>
        </Card>

        {/* Comments List */}
        <div className="space-y-6">
          <h2 className="text-2xl font-bold font-playfair">Aktuelle Kommentare</h2>
          {comments.map((comment) => (
            <Card key={comment.id} className="hover-scale">
              <CardContent className="p-6">
                <div className="flex justify-between items-start mb-4">
                  <div>
                    <h3 className="font-semibold text-lg">{comment.name}</h3>
                    <p className="text-sm text-muted-foreground">{comment.date}</p>
                  </div>
                  <div className="flex items-center gap-2">
                    <span className="text-lg text-yellow-500">{renderStars(comment.rating)}</span>
                    <span >{comment.rating}/5</span>
                  </div>
                </div>
                <p className="text-muted-foreground leading-relaxed">{comment.text}</p>
              </CardContent>
            </Card>
          ))}
        </div>
      </div>
    </div>
  );
};

export default Gaestebuch;
