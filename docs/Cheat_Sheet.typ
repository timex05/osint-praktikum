#import "template.typ": osint_doc, answer_line, callout
#show: osint_doc.with(title: "Cheat Sheet")

= OSINT-Praktikum – Cheat Sheet

== 1. Werkzeuge & Befehlsreferenz

=== Sherlock (Username-OSINT über \~400 Plattformen)
Sucht einen Benutzernamen automatisiert auf hunderten öffentlichen Websites und sozialen Netzwerken.
```bash
# Nutzernamen plattformübergreifend suchen (Timeout verhindert Hängenbleiben)
sherlock <benutzername> --timeout 5

# Nur gefundene Treffer anzeigen und Ergebnis in eine Textdatei speichern
sherlock <benutzername> --timeout 5 --print-found --output treffer.txt
```

=== ExifTool (Bild-, PDF- und Dateimetadaten)
Liest eingebettete Metadaten aus Bildern und anderen Dateiformaten aus – z. B. Kameramodell, Aufnahmezeitpunkt, oder GPS-Koordinaten.
```bash
# Alle Metadaten einer einzelnen Datei anzeigen
exiftool foto.jpg

# Wichtige Felder kompakt für alle JPEG-Bilder im Ordner ausgeben
exiftool -FileName -Make -Model -Artist -Software -DateTimeOriginal -GPSPosition *.jpg

# GPS-Koordinaten im Dezimalformat ausgeben (direkt kopierbar für OSM / Google Maps)
exiftool -n -GPSLatitude -GPSLongitude foto.jpg

```

=== pdfinfo & pdftotext (PDF-Metadaten & Volltext)
Zur schnellen Analyse von Metadaten aus PDF-Dokumenten.
```bash
# Metadaten (Autor, Erstellungssoftware, Datum, Titel) eines PDFs anzeigen
pdfinfo dokument.pdf

# Alle PDFs im aktuellen Ordner kompakt prüfen
for f in *.pdf; do echo "=== $f ==="; pdfinfo "$f" | grep -E "Title|Author|Creator|Producer|Subject|CreationDate"; done

```

== 2. Google-Dorks (Suchoperatoren)

Suchoperatoren grenzen Ergebnisse bei Google (und weitgehend auch bei Bing/DuckDuckGo) gezielt auf bestimmte Domains, Dateitypen oder Seitenteile ein und lassen sich frei kombinieren.

#table(
  columns: (0.85fr, 1.15fr, 1.35fr),
  table.header([#strong[Operator]], [#strong[Wirkung]], [#strong[Beispiel]]),
  [#raw("site:")], [Suche auf eine Domain/Subdomain beschränken], [#raw("site:example.org")],
  [#raw("filetype:") / #raw("ext:")], [Nach bestimmtem Dateityp filtern], [#raw("site:example.org filetype:pdf")],
  [#raw("intitle:")], [Begriff muss im Seitentitel vorkommen], [#raw("site:example.org intitle:Projekte")],
  [#raw("inurl:")], [Begriff muss in der URL vorkommen], [#raw("site:example.org inurl:blog")],
  [#raw("intext:")], [Begriff muss im Seitentext vorkommen], [#raw("site:example.org intext:Impressum")],
  [#raw("\"...\"")], [Exakte Wortgruppe / Phrase suchen], [#raw("\"Max Mustermann\" \"Görlitz\"")],
  [#raw("-begriff")], [Begriff oder Domain ausschließen], [#raw("site:example.org -archiv")],
  [#raw("OR")], [Einer von mehreren Begriffen (großschreiben)], [#raw("\"Max Mustermann\" (GitHub OR GitLab)")],
  [#raw("before:") / #raw("after:")], [Ergebnisse nach Zeitraum eingrenzen], [#raw("site:example.org before:2025-01-01")],
)

== 3. Weitere OSINT-Tools & Web-Ressourcen

#table(
  columns: (1.1fr, 1.5fr, 1.4fr),
  table.header([#strong[Tool]], [#strong[Einsatzzweck]], [#strong[Link]]),
  [#strong[WhatsMyName]], [Browserbasierte Username-Suche über hunderte Plattformen], [#link("https://whatsmyname.app")[#raw("whatsmyname.app")]],
  [#strong[Google Dorks]], [Übersicht & Beispiele für Google-Suchoperatoren], [#link("https://google-dorks.com")[#raw("google-dorks.com")]],
  [#strong[Wayback Machine]], [Historische Snapshots von Webseiten einsehen], [#link("https://web.archive.org")[#raw("web.archive.org")]],
  [#strong[OSINT Framework]], [Interaktiver Themenbaum mit hunderten OSINT-Quellen], [#link("https://osintframework.com")[#raw("osintframework.com")]],
)
