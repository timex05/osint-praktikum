#import "template.typ": osint_doc, answer_line, callout
#show: osint_doc.with(title: "Aufgabenblatt")

= OSINT-Praktikum - Digitaler Fußabdruck

#strong[Lehrveranstaltung:] IT-Sicherheit und Datenschutz (Bachelor, WS 2026/2027) – Hochschule Zittau/Görlitz (HSZG) \
#strong[Raum:] A304 \
#strong[Bearbeitungszeit:] ca. 50–55 Minuten \

#v(4pt)
#line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))
#v(4pt)

== 1. Ermittlungsauftrag

Unter einem offiziellen Beitrag der Hochschule Zittau/Görlitz wurden beleidigende Kommentare durch den anonymen Account #strong[#raw("@hszg-troll97")] veröffentlicht. Die Kommentare und der Account wurden kurz danach wieder gelöscht; der Hochschule liegen lediglich die untenstehenden, gesicherten Screenshots vor. \

#strong[Ihre Aufgabe:] Prüfen Sie anhand ausschließlich öffentlich zugänglicher Quellen, ob sich eine mutmaßliche Verbindung zu einer dahinterstehenden Person plausibel belegen lässt. \

=== Regeln & Recherchegrenzen
- #strong[Nur passive OSINT-Recherche:] Keine Kontaktaufnahme, keine Login-Versuche, keine Accounts anlegen.
- #strong[Keine echten unbeteiligten Personen untersuchen:] Alle Zielpersonen, Daten, Screenshots und deren Inhalt in diesem Praktikum sind vollständig fiktiv.

=== Werkzeug-Setup (Raum A304)
Für die Analyse steht ein schlanker Docker-Container bereit (keine lokale Softwareinstallation nötig). Er bindet automatisch Ihr #strong[aktuelles Verzeichnis] direkt in den Startordner #raw("/work") ein: \
```bash
docker run --rm -it -v "$PWD:/work" -w /work ghcr.io/timex05/osint-lab-tools:latest
```


#v(4pt)
#line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))
#v(4pt)

== 2. Ausgangsmaterial (Beweisstücke \#01 & \#02)

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    gutter: 12pt,
    align: top + center,
    [
      #text(size: 8.5pt, weight: "bold", fill: rgb("#475569"))[Beweisstück \#01]
      #v(4pt)
      #block(stroke: 0.6pt + rgb("#cbd5e1"), radius: 6pt, clip: true, image("images/ausgangsscreenshot.png", height: 8.2cm))
    ],
    [
      #text(size: 8.5pt, weight: "bold", fill: rgb("#475569"))[Beweisstück \#02]
      #v(4pt)
      #block(stroke: 0.6pt + rgb("#cbd5e1"), radius: 6pt, clip: true, image("images/beweisstueck_02.png", width: 95%))
    ],
  )
]

#v(4pt)
#line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))
#v(4pt)

== 3. Aufgaben

=== Aufgabe 1 – Username-OSINT & Spurenvergleich (ca. 6–8 Min.)
#strong[1.] Analysieren Sie die Ausgangsscreenshots (#raw("Beweisstück #01") und #raw("Beweisstück #02")) sorgfältig.

#strong[2.] Steht der Account mit einem anderen Account in Verbindung?

#table(
  columns: (1.8fr, 1fr, 1fr),
  table.header([#strong[Gefundene Platform]], [#strong[False Positiv ?]], [#strong[Echter Account ?]]),
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
)

Einer der Accounts postet relevante Informationen, suchen sie diese und fahren sie mit Aufgabe 2 fort.



=== Aufgabe 2 – Google-Dorking & Website-Recherche (ca. 7–8 Min.)
#strong[1.] Untersuchen Sie die Accounts, die Sie gefunden haben: Wie lautet die URL der persönlichen Website der Zielperson?

#answer_line()

#strong[2.] Untersuchen Sie die gefundene persönliche Website gezielt. Welche Unterseiten, Projekte und Dokumente lassen sich finden?

#table(
  columns: (1fr, 1fr),
  table.header([#strong[Verwendeter Google-Dork]], [#strong[Treffer]]),
  [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)],
)


#strong[3.] Auf welche externen Plattformen verweist die Website?

#answer_line()

#strong[4.] Welches Repository wird verlinkt?

#answer_line()

#strong[5.] Prüfen Sie die auf der Website eingebetteten Medien/Bilder genauer: Von welcher Domain werden sie geladen – und was entdecken Sie dort?

Medien-Domain / Fund: #box(width: 1fr, line(length: 100%, stroke: 0.6pt + rgb("#64748b")))

#pagebreak()

=== Aufgabe 3 – PDF- und Bildmetadaten (ca. 8–10 Min.)
#strong[1.] Laden Sie die gefundenen PDF-Dokumente herunter und analysieren Sie deren Metadaten. Welche Autoren, Erstellungsprogramme und Auffälligkeiten zeigen sich?

#table(
  columns: (1.2fr, 1fr, 1.2fr),
  table.header([#strong[PDF-Datei]], [#strong[Autor]], [#strong[Software / Creator]]),
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
)

#strong[2.] Laden Sie die Originalbilder herunter und lesen Sie die Bildmetadaten aus. Welche Kamera-, Software-, Artist- und GPS-Daten sind vorhanden – und wo fehlen Angaben?

#table(
  columns: (1.2fr, 1.1fr, 1.1fr),
  table.header([#strong[Bilddatei]], [#strong[Kamera / Software]], [#strong[GPS-Koordinaten]]),
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
)

#strong[3.] Welche neue, zentrale Information über die Person ergibt sich aus den Metadaten?

#answer_line()

=== Aufgabe 4 – Geolokalisierung (ca. 8–10 Min.)
#strong[1.] Bestimmen Sie die öffentlichen Aufnahmeorte der Bilder mithilfe von GPS-Daten, Karten-/Geodiensten und sichtbaren Bildmerkmalen (Architektur, Schilder, Umgebung).

#table(
  columns: (1.1fr, 1.3fr, 1.2fr),
  table.header([#strong[Bilddatei]], [#strong[Ermittelter Ort]], [#strong[Methode (GPS / Visuell)]]),
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#v(10pt)], [#v(10pt)], [#v(10pt)],
)


#strong[2.] Vergleichen Sie bei Bildern mit GPS-Daten die Koordinaten mit dem tatsächlich sichtbaren Motiv. Welcher Widerspruch entsteht?

#answer_line()

=== Aufgabe 5 – Historische Webseitenanalyse (ca. 5 Min.)
#strong[1.] Gibt es Hinweise darauf, dass persönliche Angaben auf der Website entfernt wurden? Prüfen Sie historische Stände der Website.

Archiv-Quelle / Zeitstempel: #box(width: 1fr, line(length: 100%, stroke: 0.6pt + rgb("#64748b")))

#strong[2.] Welche entfernten Informationen kommen im Vergleich zur aktuellen Live-Version zum Vorschein?

#answer_line()

=== Aufgabe 6 – Abschließende Beweisquelle (ca. 4–5 Min.)
#strong[1.] Recherchieren Sie die im vorherigen Schritt entdeckte Organisation bzw. Vereinszugehörigkeit. Welche Website oder Berichte lassen sich finden?

URL: #box(width: 1fr, line(length: 100%, stroke: 0.6pt + rgb("#64748b")))

#strong[2.] Easter Egg:

#answer_line()

== 4. Ermittlungsakte / Steckbrief

1. Vervollständigen Sie die Tabelle mit Informationen aus allen Aufgaben.

#table(
  columns: (1.1fr, 1.3fr, 1.2fr, 1.1fr),
  table.header([#strong[Feld]], [#strong[Erkenntnis]], [#strong[Quelle (URL / Datei)]], [#strong[Status #emph[(Bestätigt / Plausibel / Vermutung / Widersprüchlich / Offen)]]]),
  [#strong[Fallnummer]], [HSZG-OSINT-2026-01], [Aufgabenblatt], [Bestätigt],
  [#strong[Anonymer Account]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Vermuteter Haupt-Alias]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Fiktiver Klarname]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Alter / Geburtsjahr]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Wohnort]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Persönliche Website]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[GitHub-Repository]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Projekte & Interessen]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Vereinszugehörigkeit]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
  [#strong[Verifizierte Aufnahmeorte]], [#v(10pt)], [#v(10pt)], [#v(10pt)],
)


=== Abschließende Bewertung & Diskussion
#strong[1.] #strong[Bewertung der Beweislage:] Was lässt sich mit hoher Sicherheit belegen – und wo bleiben Lücken (z. B. tatsächliche Urheberschaft des anonymen Kommentars)?

#strong[2.] #strong[Reflexion:] Welche einzelne unachtsame Preisgabe war im Nachhinein der größte „Domino-Stein“? Wie hätte die Person diesen digitalen Fußabdruck vermeiden können?

