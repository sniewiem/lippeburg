
const Impressum = () => {
  return (
    <div className="container mx-auto px-4 py-8">
      <div className="max-w-3xl mx-auto">
        <h1 className="text-4xl font-bold text-theater-purple mb-8">Impressum</h1>
        
        <div className="space-y-6 text-foreground">
          <section>
            <h2 className="text-2xl font-semibold mb-3">Angaben gemäß § 5 TMG</h2>
            <div className="space-y-2">
              <p><strong>Theater Gruppe Boke e.V.</strong></p>
              <p>Musterstraße 123</p>
              <p>12345 Boke</p>
              <p>Deutschland</p>
            </div>
          </section>

          <section>
            <h2 className="text-2xl font-semibold mb-3">Vertreten durch</h2>
            <p>1. Vorsitzende: Max Mustermann</p>
            <p>2. Vorsitzende: Maria Musterfrau</p>
          </section>

          <section>
            <h2 className="text-2xl font-semibold mb-3">Kontakt</h2>
            <div className="space-y-2">
              <p>Telefon: +49 (0) 123 456789</p>
              <p>E-Mail: info@theater-gruppe-boke.de</p>
            </div>
          </section>

          <section>
            <h2 className="text-2xl font-semibold mb-3">Registereintrag</h2>
            <div className="space-y-2">
              <p>Eintragung im Vereinsregister</p>
              <p>Registergericht: Amtsgericht Boke</p>
              <p>Registernummer: VR 12345</p>
            </div>
          </section>

          <section>
            <h2 className="text-2xl font-semibold mb-3">Verantwortlich für den Inhalt nach § 55 Abs. 2 RStV</h2>
            <div className="space-y-2">
              <p>Max Mustermann</p>
              <p>Musterstraße 123</p>
              <p>12345 Boke</p>
            </div>
          </section>

          <section>
            <h2 className="text-2xl font-semibold mb-3">Haftung für Inhalte</h2>
            <p className="text-sm leading-relaxed">
              Als Diensteanbieter sind wir gemäß § 7 Abs.1 TMG für eigene Inhalte auf diesen Seiten nach den allgemeinen Gesetzen verantwortlich. Nach §§ 8 bis 10 TMG sind wir als Diensteanbieter jedoch nicht unter der Verpflichtung, übermittelte oder gespeicherte fremde Informationen zu überwachen oder nach Umständen zu forschen, die auf eine rechtswidrige Tätigkeit hinweisen.
            </p>
          </section>
        </div>
      </div>
    </div>
  );
};

export default Impressum;
