
import { useState } from "react";
// import { Button } from "@/components/ui/button";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "../components/ui/card";
// import { Input } from "@/components/ui/input";
// import { Label } from "@/components/ui/label";
// import { Textarea } from "@/components/ui/textarea";
import { toast } from "../hooks/use-toast";
import { MapPin, Phone, Mail, Clock } from "lucide-react";

const Kontakt = () => {
  const [formData, setFormData] = useState({
    name: "",
    email: "",
    subject: "",
    message: "",
  });

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    
    if (!formData.name || !formData.email || !formData.message) {
      toast({
        title: "Fehler",
        description: "Bitte füllen Sie alle Pflichtfelder aus.",
        variant: "destructive",
      });
      return;
    }

    toast({
      title: "Nachricht gesendet!",
      description: "Vielen Dank für Ihre Nachricht. Wir melden uns bald bei Ihnen.",
    });

    // Reset form
    setFormData({
      name: "",
      email: "",
      subject: "",
      message: "",
    });
  };

  return (
    <div className="min-h-screen py-16 px-4">
      <div className="max-w-6xl mx-auto">
        <div className="text-center mb-12">
          <h1 className="text-4xl font-bold mb-4 font-playfair">Kontakt</h1>
          <p className="text-lg text-muted-foreground">
            Nehmen Sie Kontakt mit uns auf - wir freuen uns auf Ihre Nachricht
          </p>
        </div>

        <div className="grid lg:grid-cols-2 gap-12">
          {/* Contact Form */}
          <Card>
            <CardHeader>
              <CardTitle className="text-2xl">Kontaktformular</CardTitle>
              <CardDescription>
                Senden Sie uns eine Nachricht und wir melden uns umgehend bei Ihnen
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
                  <label htmlFor="subject">Betreff</label>
                  <input
                    id="subject"
                    value={formData.subject}
                    onChange={(e) => setFormData({ ...formData, subject: e.target.value })}
                    placeholder="Worum geht es?"
                  />
                </div>

                <div>
                  <label htmlFor="message">Nachricht *</label>
                  <textarea
                    id="message"
                    value={formData.message}
                    onChange={(e) => setFormData({ ...formData, message: e.target.value })}
                    placeholder="Ihre Nachricht an uns..."
                    rows={6}
                    required
                  />
                </div>

                <button type="submit" className="w-full">
                  Nachricht senden
                </button>
              </form>
            </CardContent>
          </Card>

          {/* Contact Information and Map */}
          <div className="space-y-8">
            {/* Contact Details */}
            <Card>
              <CardHeader>
                <CardTitle>Theater Gruppe Boke</CardTitle>
                <CardDescription>Ihre Anlaufstelle für unvergessliche Theatererlebnisse</CardDescription>
              </CardHeader>
              <CardContent className="space-y-6">
                <div className="flex items-start gap-3">
                  <MapPin className="h-5 w-5 text-primary mt-1" />
                  <div>
                    <p className="font-medium">Adresse</p>
                    <p className="text-muted-foreground">
                      Hauptstraße 123<br />
                      12345 Boke<br />
                      Deutschland
                    </p>
                  </div>
                </div>

                <div className="flex items-start gap-3">
                  <Phone className="h-5 w-5 text-primary mt-1" />
                  <div>
                    <p className="font-medium">Telefon</p>
                    <p className="text-muted-foreground">+49 (0) 123 456789</p>
                    <p className="text-sm text-muted-foreground">Ticket-Hotline</p>
                  </div>
                </div>

                <div className="flex items-start gap-3">
                  <Mail className="h-5 w-5 text-primary mt-1" />
                  <div>
                    <p className="font-medium">E-Mail</p>
                    <p className="text-muted-foreground">info@theater-boke.de</p>
                    <p className="text-sm text-muted-foreground">Wir antworten binnen 24 Stunden</p>
                  </div>
                </div>

                <div className="flex items-start gap-3">
                  <Clock className="h-5 w-5 text-primary mt-1" />
                  <div>
                    <p className="font-medium">Öffnungszeiten</p>
                    <div className="text-muted-foreground space-y-1">
                      <p>Montag - Freitag: 10:00 - 18:00</p>
                      <p>Samstag: 10:00 - 14:00</p>
                      <p>Sonntag: Geschlossen</p>
                      <p className="text-sm">An Vorstellungstagen bis 30 Min. vor Beginn</p>
                    </div>
                  </div>
                </div>
              </CardContent>
            </Card>

            {/* Google Maps */}
            <Card>
              <CardHeader>
                <CardTitle>So finden Sie uns</CardTitle>
                <CardDescription>
                  Unser Theater liegt zentral in Boke mit guter Anbindung
                </CardDescription>
              </CardHeader>
              <CardContent>
                <div className="w-full h-64 bg-muted rounded-lg flex items-center justify-center">
                  <iframe
                    src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d2428.123456789!2d7.123456!3d51.123456!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x0!2sBoke%2C%20Deutschland!5e0!3m2!1sde!2sde!4v1234567890"
                    width="100%"
                    height="100%"
                    style={{ border: 0 }}
                    allowFullScreen
                    loading="lazy"
                    referrerPolicy="no-referrer-when-downgrade"
                    title="Theater Gruppe Boke Location"
                    className="rounded-lg"
                  />
                </div>
                <div className="mt-4 p-4 bg-muted/50 rounded-lg">
                  <h4 className="font-medium mb-2">Anfahrt</h4>
                  <div className="text-sm text-muted-foreground space-y-1">
                    <p><strong>Mit dem Auto:</strong> Parkplätze direkt vor dem Theater verfügbar</p>
                    <p><strong>Öffentlich:</strong> Bushaltestelle "Boke Zentrum" (50m entfernt)</p>
                    <p><strong>Zu Fuß:</strong> Vom Bahnhof Boke ca. 5 Minuten Fußweg</p>
                  </div>
                </div>
              </CardContent>
            </Card>
          </div>
        </div>
      </div>
    </div>
  );
};

export default Kontakt;
