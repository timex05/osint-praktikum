#import "/docs/template.typ": osint_doc, answer_line, callout
#show: osint_doc.with(title: "Aufgabenblatt")

= OSINT-Praktikum: Operation Digital Footprint

#strong[Lehrveranstaltung:] IT-Sicherheit und Datenschutz (Bachelor, WS 2026/2027) – Hochschule Zittau/Görlitz (HSZG) \
#strong[Raum:] A304 (Netz- und IT-Sicherheitslabor) \
#strong[Bearbeitungszeit:] ca. 50–55 Minuten \

#v(4pt)
#line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))
#v(4pt)

== 1. Ermittlungsauftrag

Unter einem offiziellen Beitrag der Hochschule Zittau/Görlitz wurden beleidigende Kommentare durch den anonymen Account #strong[#raw("@hszg-troll97")] veröffentlicht. Die Kommentare und der Account wurden kurz danach wieder gelöscht; der Hochschule liegen lediglich die untenstehenden, gesicherten Screenshots vor. \

#strong[Ihre Aufgabe:] Prüfen Sie anhand ausschließlich öffentlich zugänglicher Quellen, ob sich eine mutmaßliche Verbindung zu einer dahinterstehenden Person plausibel belegen lässt. Dokumentieren Sie Ihre Ergebnisse sachlich in einer Ermittlungsakte (Steckbrief). \

=== Regeln & Recherchegrenzen
- #strong[Nur passive OSINT-Recherche:] Keine Kontaktaufnahme, keine Login-Versuche, keine Accounts anlegen.
- #strong[Keine echten unbeteiligten Personen untersuchen:] Alle Zielpersonen und Trainingsquellen in diesem Praktikum sind vollständig fiktiv.
- #strong[Beweisqualität sauber trennen:] Kennzeichnen Sie jede Erkenntnis als #strong[Bestätigt], #strong[Plausibel], #strong[Vermutung], #strong[Widersprüchlich] oder #strong[Nicht belegbar].


=== Werkzeug-Setup (Raum A304)
Für die Analyse steht ein schlanker Docker-Container bereit (keine lokale Softwareinstallation nötig). Er bindet automatisch Ihr #strong[aktuelles Verzeichnis] direkt in den Startordner #raw("/work") ein: \
```bash
docker run --rm -it -v "$PWD:/work" -w /work ghcr.io/timex05/osint-lab-tools:latest
```


#v(4pt)
#line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))
#v(4pt)

== 2. Ausgangsmaterial (Beweisstücke \#01 & \#02)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  align: top + center,
  [
    #text(size: 8.5pt, weight: "bold", fill: rgb("#475569"))[Beweisstück \#01]
    #v(4pt)
    #block(stroke: 0.6pt + rgb("#cbd5e1"), radius: 6pt, clip: true, image("/content/beweispaket/ausgangsscreenshot.png", width: 92%))
  ],
  [
    #text(size: 8.5pt, weight: "bold", fill: rgb("#475569"))[Beweisstück \#02]
    #v(4pt)
    #block(stroke: 0.6pt + rgb("#cbd5e1"), radius: 6pt, clip: true, image("/content/beweispaket/beweisstueck_02.png", width: 92%))
  ],
)

#v(4pt)
#line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))
#v(4pt)

== 3. Aufgaben

=== Aufgabe 1 – Username-OSINT & Spurenvergleich (ca. 6–8 Min.)
#strong[1.] Analysieren Sie den Ausgangsscreenshot (#raw("Beweisstück #01")) sorgfältig.

#strong[2.] Prüfen Sie den Accountnamen, prüfen Sie die gemeldeten Treffer kritisch auf #strong[False Positives] (z. B. Cookie-Banner oder Fehlerseiten mit HTTP 200) und identifizieren Sie das echte Profil von #raw("hszg-troll97").

Echte Accounts/Plattformen: \
#answer_line()

False Positives: \
#answer_line()


#strong[3.] Steht der Account mit einem anderen Account in Verbindung?

#answer_line()

#strong[4.] Wie lassen sich die Accounts korrelieren?

#answer_line()



=== Aufgabe 2 – Google-Dorking & Website-Recherche (ca. 7–8 Min.)
#strong[1.] Untersuchen Sie die Accounts, die Sie gefunden haben: Wie lautet die URL der persönlichen Website der Zielperson?

#answer_line()

#strong[2.] Untersuchen Sie die gefundene persönliche Website gezielt. Welche Unterseiten, Projekte und Dokumente lassen sich finden?

#table(
  columns: (1fr, 1fr),
  table.header([#strong[Verwendeter Google-Dork]], [#strong[Gefundene URL / Treffer]]),
  [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)],
)


#strong[3.] Auf welche externen Plattformen bzw. Repositories verweist die Website?

#answer_line()

#strong[4.] Prüfen Sie die auf der Website eingebetteten Medien/Bilder genauer: Von welcher Domain werden sie geladen – und was entdecken Sie dort?

Medien-Domain / Fund: #box(width: 1fr, line(length: 100%, stroke: 0.6pt + rgb("#64748b"))) \

=== Aufgabe 3 – PDF- und Bildmetadaten (ca. 8–10 Min.)
#strong[1.] Laden Sie die gefundenen PDF-Dokumente herunter und analysieren Sie deren Metadaten. Welche Autoren, Erstellungsprogramme und Auffälligkeiten zeigen sich?

#table(
  columns: (1fr, 1fr, 1fr, 1fr),
  table.header([#strong[PDF-Datei]], [#strong[Autor]], [#strong[Software / Creator]], [#strong[Auffälligkeit]]),
  [#v(10pt)], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)], [#v(10pt)],
)


#strong[2.] Laden Sie die Originalbilder herunter und lesen Sie die Bildmetadaten aus. Welche Kamera-, Software-, Artist- und GPS-Daten sind vorhanden – und wo fehlen Angaben?

#table(
  columns: (1fr, 1fr, 1fr, 1fr),
  table.header([#strong[Bilddatei]], [#strong[Kamera / Software]], [#strong[GPS-Koordinaten]], [#strong[Besonderheit]]),
  [#v(10pt)], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)], [#v(10pt)],
)


#strong[3.] Welche neue, zentrale Erkenntnis ergibt sich aus den Metadaten – und fällt Ihnen ein möglicher Widerspruch auf?

#answer_line()

=== Aufgabe 4 – Geolokalisierung (ca. 8–10 Min.)
#strong[1.] Bestimmen Sie die öffentlichen Aufnahmeorte der Bilder mithilfe von GPS-Daten, Karten-/Geodiensten und sichtbaren Bildmerkmalen (Architektur, Schilder, Umgebung).

#table(
  columns: (1fr, 1fr, 1fr, 1fr),
  table.header([#strong[Bilddatei]], [#strong[Ermittelter Ort]], [#strong[Methode (GPS / Visuell)]], [#strong[Bestätigt?]]),
  [#v(10pt)], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)], [#v(10pt)],
)


#strong[2.] Vergleichen Sie bei Bildern mit GPS-Daten die Koordinaten mit dem tatsächlich sichtbaren Motiv. Welcher Widerspruch entsteht – und welche OSINT-Lehre ziehen Sie daraus?

#answer_line()

=== Aufgabe 5 – Historische Webseitenanalyse (ca. 5 Min.)
#strong[1.] Gibt es Hinweise darauf, dass persönliche Angaben auf der Website entfernt wurden? Prüfen Sie historische Stände der Website.

Archiv-Quelle / Zeitstempel: #box(width: 1fr, line(length: 100%, stroke: 0.6pt + rgb("#64748b"))) \

#strong[2.] Welche entfernten Informationen kommen im Vergleich zur aktuellen Live-Version zum Vorschein?

#table(
  columns: (1fr, 1fr, 1fr),
  table.header([#strong[Kategorie (z. B. Name, Alter, Ort, Verein, Kontakt)]], [#strong[Archivierter Stand]], [#strong[Aktuelle Seite]]),
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
)



=== Aufgabe 6 – Abschließende Beweisquelle (ca. 4–5 Min.)
#strong[1.] Recherchieren Sie die im vorherigen Schritt entdeckte Organisation bzw. Vereinszugehörigkeit. Welche Website oder Berichte lassen sich finden?

Quelle / URL: #box(width: 1fr, line(length: 100%, stroke: 0.6pt + rgb("#64748b"))) \

#strong[2.] Welche bisher gesammelten Erkenntnisse (Name, Ort, Hobby, Zeitraum) werden durch diese unabhängige Quelle bestätigt?

#answer_line()

#v(4pt)
#line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))
#v(4pt)

== 4. Ermittlungsakte / Steckbrief (Vorlage zum Ausfüllen)

#table(
  columns: (1fr, 1fr, 1fr, 1fr),
  table.header([#strong[Feld]], [#strong[Erkenntnis]], [#strong[Quelle (URL / Datei)]], [#strong[Status #emph[(Bestätigt / Plausibel / Vermutung / Widersprüchlich / Offen)]]]),
  [#strong[Fallnummer]], [HSZG-OSINT-2026-01], [Aufgabenblatt], [Bestätigt],
  [#strong[Anonymer Account]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Vermuteter Haupt-Alias]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Fiktiver Klarname]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Alter / Geburtsjahr]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Wohnort (Stadtebene)]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Persönliche Website]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[GitHub-Repository]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Projekte & Interessen]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Vereinszugehörigkeit]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Verifizierte Aufnahmeorte]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Widersprüche (z. B. EXIF)]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
)


=== Abschließende Bewertung & Reflexion
#strong[1.] #strong[Bewertung der Beweislage:] Was lässt sich mit hoher Sicherheit belegen – und wo bleiben Lücken (z. B. tatsächliche Urheberschaft des anonymen Kommentars)?

#answer_line()

#answer_line()

#strong[2.] #strong[Reflexion:] Welche einzelne unachtsame Preisgabe war im Nachhinein der größte „Domino-Stein“? Wie hätte die Person diesen digitalen Fußabdruck vermeiden können?

#answer_line()

#answer_line()
