
import { useEffect, useState } from "react";
// import { Button } from "@/components/ui/button";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "../components/ui/card";
// import { Input } from "@/components/ui/input";
// import { Label } from "@/components/ui/label";
// import { Textarea } from "@/components/ui/textarea";
// import { Badge } from "@/components/ui/badge";
import { toast } from "../hooks/use-toast";
import { getcurrentPlay } from "../api";
import { MapPin, Phone, Mail } from "lucide-react";

const Tickets = () => {
  const [formData, setFormData] = useState({
    name: "",
    email: "",
    phone: "",
    selectedShow: "",
    ticketCount: 1,
    message: "",
  });

  const [currentPlay, setCurrentPlay] = useState<any>(null);

  useEffect(() => {
      (async () => {
        const curr = await Promise.all([
          getcurrentPlay(),
        ]);
        setCurrentPlay(curr);
      })().catch(err => console.error(err));
    }, []);

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    
    if (!formData.name || !formData.email || !formData.selectedShow) {
      toast({
        title: "Fehler",
        description: "Bitte füllen Sie alle Pflichtfelder aus.",
        variant: "destructive",
      });
      return;
    }

    toast({
      title: "Buchungsanfrage gesendet!",
      description: "Wir werden uns in Kürze bei Ihnen melden.",
    });

    // Reset form
    setFormData({
      name: "",
      email: "",
      phone: "",
      selectedShow: "",
      ticketCount: 1,
      message: "",
    });
  };

  return (
    <div className="min-h-screen py-16 px-4">
      <div className="max-w-6xl mx-auto">
        <div className="text-center mb-12">
          <h1 className="text-4xl font-bold mb-4 font-playfair">Tickets buchen</h1>
          <p className="text-lg text-muted-foreground">
            Sichern Sie sich Ihre Plätze für unsere aktuelle Produktion
          </p>
        </div>

        <div className="grid lg:grid-cols-2 gap-12">
          {/* Booking Form */}
          <Card>
            <CardHeader>
              <CardTitle className="text-2xl">Ticket-Reservierung</CardTitle>
              <CardDescription>
                Füllen Sie das Formular aus, um Ihre Tickets zu reservieren
              </CardDescription>
            </CardHeader>
            <CardContent>
              <form onSubmit={handleSubmit} className="space-y-6">
                <div className="grid sm:grid-cols-2 gap-4">
                  <div>
                    <label htmlFor="name">Name *</label>
                    <input
                      id="name"
                      value={formData.name}
                      onChange={(e) => setFormData({ ...formData, name: e.target.value })}
                      placeholder="Ihr vollständiger Name"
                      required
                    />
                  </div>
                  <div>
                    <label htmlFor="email">E-Mail *</label>
                    <input
                      id="email"
                      type="email"
                      value={formData.email}
                      onChange={(e) => setFormData({ ...formData, email: e.target.value })}
                      placeholder="ihre.email@beispiel.de"
                      required
                    />
                  </div>
                </div>
                <div>
                  <label htmlFor="phone">Telefon</label>
                  <input
                    id="phone"
                    type="tel"
                    value={formData.phone}
                    onChange={(e) => setFormData({ ...formData, phone: e.target.value })}
                    placeholder="Ihre Telefonnummer"
                  />
                </div>

                <div>
                  <label htmlFor="show">Vorstellung auswählen *</label>
                  <select
                    id="show"
                    value={formData.selectedShow}
                    onChange={(e) => setFormData({ ...formData, selectedShow: e.target.value })}
                    className="w-full p-2 border border-input bg-background rounded-md mt-1"
                    required
                  >
                    <option value="">Bitte wählen Sie eine Vorstellung</option>
                    {/* {showTimes.map((show, index) => (
                      <option key={index} value={`${show.date} - ${show.time1}`}>
                        {show.playType} am {show.date} um {show.time1}
                        {show.time2 && ` / ${show.time2}`}
                      </option>
                    ))} */}
                    <span> Hier müssen noch die Vorstellunge rein</span>
                  </select>
                </div>

                <div>
                  <label htmlFor="ticketCount">Anzahl Tickets</label>
                  <select
                    id="ticketCount"
                    value={formData.ticketCount}
                    onChange={(e) => setFormData({ ...formData, ticketCount: parseInt(e.target.value) })}
                    className="w-full p-2 border border-input bg-background rounded-md mt-1"
                  >
                    {[1, 2, 3, 4, 5, 6, 7, 8].map(num => (
                      <option key={num} value={num}>{num} Ticket{num > 1 ? 's' : ''}</option>
                    ))}
                  </select>
                </div>

                <div>
                  <label htmlFor="message">Nachricht</label>
                  <textarea
                    id="message"
                    value={formData.message}
                    onChange={(e) => setFormData({ ...formData, message: e.target.value })}
                    placeholder="Besondere Wünsche oder Anmerkungen..."
                    rows={3}
                  />
                </div>

                <button type="submit" className="w-full">
                  Tickets reservieren
                </button>
              </form>
            </CardContent>
          </Card>

          {/* Info Section */}
          <div className="space-y-8">
            {/* Current Play Info */}
            <Card>
              <CardHeader>
                <CardTitle>Aktuelles Stück</CardTitle>
              </CardHeader>
              <CardContent>
                <div className="space-y-4">
                  <div>
                    <h3 className="font-bold text-lg font-playfair">{currentPlay?.title}</h3>
                    <p className="text-muted-foreground">{currentPlay?.subtitle}</p>
                  </div>
                  <div 
                    className="h-32 bg-cover bg-center rounded-lg"
                    style={{ backgroundImage: `url(${currentPlay?.image})` }}
                  />
                  <p className="text-sm text-muted-foreground line-clamp-3">
                    {currentPlay?.summary}
                  </p>
                </div>
              </CardContent>
            </Card>

            {/* Show Times */}
            <Card>
              <CardHeader>
                <CardTitle>Vorstellungen</CardTitle>
                <CardDescription>Alle Termine im Überblick</CardDescription>
              </CardHeader>
              <CardContent>
                <div className="space-y-4">
                  {/* {showTimes.map((show, index) => (
                    <div key={index} className="flex items-center justify-between p-3 border rounded-lg">
                      <div>
                        <div className="flex items-center gap-2 mb-1">
                          <span className="font-medium">
                            {show.playType}
                          </span>
                        </div>
                        <div className="flex items-center gap-2 text-sm text-muted-foreground">
                          <Calendar className="h-4 w-4" />
                          {show.date}
                        </div>
                      </div>
                      <div className="text-right">
                        <div className="flex items-center gap-1 font-medium">
                          <Clock className="h-4 w-4" />
                          {show.time1}
                          {show.time2 && ` / ${show.time2}`}
                        </div>
                      </div>
                    </div>
                  ))} */}
                  <div className="text-sm text-muted-foreground">
                    Hier müssen noch die Vorstellungszeiten rein
                  </div>
                </div>
              </CardContent>
            </Card>

            {/* Contact Info */}
            <Card>
              <CardHeader>
                <CardTitle>Kontakt & Information</CardTitle>
              </CardHeader>
              <CardContent>
                <div className="space-y-4">
                  <div className="flex items-center gap-3">
                    <MapPin className="h-5 w-5 text-muted-foreground" />
                    <div>
                      <p className="font-medium">Theater Gruppe Boke</p>
                      <p className="text-sm text-muted-foreground">
                        Hauptstraße 123<br />
                        12345 Boke
                      </p>
                    </div>
                  </div>
                  <div className="flex items-center gap-3">
                    <Phone className="h-5 w-5 text-muted-foreground" />
                    <div>
                      <p className="font-medium">+49 (0) 123 456789</p>
                      <p className="text-sm text-muted-foreground">Mo-Fr 10-18 Uhr</p>
                    </div>
                  </div>
                  <div className="flex items-center gap-3">
                    <Mail className="h-5 w-5 text-muted-foreground" />
                    <div>
                      <p className="font-medium">info@theater-boke.de</p>
                      <p className="text-sm text-muted-foreground">Wir antworten binnen 24h</p>
                    </div>
                  </div>
                </div>
              </CardContent>
            </Card>

            {/* Pricing Info */}
            <Card>
              <CardHeader>
                <CardTitle>Preise</CardTitle>
              </CardHeader>
              <CardContent>
                <div className="space-y-2">
                  <div className="flex justify-between">
                    <span>Regulär</span>
                    <span className="font-medium">18,00 €</span>
                  </div>
                  <div className="flex justify-between">
                    <span>Ermäßigt*</span>
                    <span className="font-medium">15,00 €</span>
                  </div>
                  <div className="flex justify-between">
                    <span>Premiere</span>
                    <span className="font-medium">20,00 €</span>
                  </div>
                  <hr className="my-2" />
                  <p className="text-xs text-muted-foreground">
                    * Ermäßigung für Schüler, Studenten, Senioren und Gruppen ab 10 Personen
                  </p>
                </div>
              </CardContent>
            </Card>
          </div>
        </div>
      </div>
    </div>
  );
};

export default Tickets;
