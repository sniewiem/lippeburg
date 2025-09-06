
const Datenschutz = () => {
  return (
    <div className="container mx-auto px-4 py-8">
      <div className="max-w-3xl mx-auto">
        <h1 className="text-4xl font-bold text-theater-purple mb-8">Datenschutzerklärung</h1>
        
        <div className="space-y-6 text-foreground">
          <section>
            <h2 className="text-2xl font-semibold mb-3">1. Datenschutz auf einen Blick</h2>
            <h3 className="text-xl font-medium mb-2">Allgemeine Hinweise</h3>
            <p className="text-sm leading-relaxed mb-4">
              Die folgenden Hinweise geben einen einfachen Überblick darüber, was mit Ihren personenbezogenen Daten passiert, wenn Sie diese Website besuchen. Personenbezogene Daten sind alle Daten, mit denen Sie persönlich identifiziert werden können.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-semibold mb-3">2. Verantwortliche Stelle</h2>
            <p className="text-sm leading-relaxed mb-4">
              Die verantwortliche Stelle für die Datenverarbeitung auf dieser Website ist:
            </p>
            <div className="space-y-2 mb-4">
              <p><strong>Theater Gruppe Boke e.V.</strong></p>
              <p>Max Mustermann</p>
              <p>Musterstraße 123</p>
              <p>12345 Boke</p>
              <p>Telefon: +49 (0) 123 456789</p>
              <p>E-Mail: info@theater-gruppe-boke.de</p>
            </div>
          </section>

          <section>
            <h2 className="text-2xl font-semibold mb-3">3. Datenerfassung auf dieser Website</h2>
            <h3 className="text-xl font-medium mb-2">Server-Log-Dateien</h3>
            <p className="text-sm leading-relaxed mb-4">
              Der Provider der Seiten erhebt und speichert automatisch Informationen in so genannten Server-Log-Dateien, die Ihr Browser automatisch an uns übermittelt. Dies sind:
            </p>
            <ul className="list-disc list-inside text-sm space-y-1 mb-4">
              <li>Browsertyp und Browserversion</li>
              <li>verwendetes Betriebssystem</li>
              <li>Referrer URL</li>
              <li>Hostname des zugreifenden Rechners</li>
              <li>Uhrzeit der Serveranfrage</li>
              <li>IP-Adresse</li>
            </ul>
          </section>

          <section>
            <h2 className="text-2xl font-semibold mb-3">4. Kontaktformular</h2>
            <p className="text-sm leading-relaxed mb-4">
              Wenn Sie uns per Kontaktformular Anfragen zukommen lassen, werden Ihre Angaben aus dem Anfrageformular inklusive der von Ihnen dort angegebenen Kontaktdaten zwecks Bearbeitung der Anfrage und für den Fall von Anschlussfragen bei uns gespeichert.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-semibold mb-3">5. Ihre Rechte</h2>
            <p className="text-sm leading-relaxed mb-4">
              Sie haben jederzeit das Recht unentgeltlich Auskunft über Herkunft, Empfänger und Zweck Ihrer gespeicherten personenbezogenen Daten zu erhalten. Sie haben außerdem ein Recht, die Berichtigung, Sperrung oder Löschung dieser Daten zu verlangen.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-semibold mb-3">6. Google Maps</h2>
            <p className="text-sm leading-relaxed mb-4">
              Diese Website nutzt den Kartendienst Google Maps. Anbieter ist die Google Ireland Limited („Google"), Gordon House, Barrow Street, Dublin 4, Irland. Zur Nutzung der Funktionen von Google Maps ist es notwendig, Ihre IP-Adresse zu speichern.
            </p>
          </section>
        </div>
      </div>
    </div>
  );
};

export default Datenschutz;
