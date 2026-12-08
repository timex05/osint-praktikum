#import "template.typ": osint_doc, answer_line, callout
#show: osint_doc.with(title: "Cheat Sheet")

= OSINT-Praktikum – Cheat Sheet & Gestaffelte Hinweise

#strong[Kurzreferenz für Werkzeuge, Befehle und schrittweise Hilfestellungen] #emph[(ohne Punkteabzug)] \

#v(4pt)
#line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))
#v(4pt)

== 1. Docker-Tool-Container starten (Raum A304)

```bash
# Container starten – das aktuelle Verzeichnis ($PWD) ist direkt unter /work verfügbar
docker run --rm -it -v "$PWD:/work" -w /work ghcr.io/timex05/osint-lab-tools:latest
```


=== Dateien herunterladen (#raw("curl") / #raw("wget"))
```bash
# Einzelne Datei herunterladen (Original unverändert speichern)
curl -LO https://gallery.timexspace.de/images/01_viadukt_abend.jpg

# Mehrere Dateien oder GitHub-PDFs herunterladen
wget https://raw.githubusercontent.com/p-dev97/homelab-pulse/main/docs/project-report.pdf
```


#v(4pt)
#line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))
#v(4pt)

== 2. Befehlsreferenz

=== Sherlock (Username-OSINT über \~400 Plattformen)
```bash
# Nutzernamen plattformübergreifend suchen (im Docker-Tool-Container vorinstalliert)
sherlock hszg-troll97 --timeout 5

# Alternativ im Browser: https://whatsmyname.app
```

#emph[Wichtig:] Einzelne Seiten liefern wegen Cookie-Bannern oder HTTP-200-Fehlerseiten False Positives – #strong[jeden Treffer im Browser manuell öffnen und verifizieren!] \

=== ExifTool (Bild- und PDF-Metadaten)
```bash
# Alle Metadaten einer Datei anzeigen
exiftool 01_viadukt_abend.jpg

# Wichtige Felder kompakt über alle Bilder ausgeben
exiftool -FileName -Make -Model -Artist -Software -DateTimeOriginal -GPSPosition *.jpg

# GPS-Koordinaten im Dezimalformat (direkt für OSM / Google Maps)
exiftool -n -GPSLatitude -GPSLongitude 01_viadukt_abend.jpg
```


=== pdfinfo (PDF-Metadaten)
```bash
# Metadaten eines PDFs auslesen
pdfinfo project-report.pdf

# Alle PDFs im Ordner kompakt prüfen
for f in *.pdf; do echo "=== $f ==="; pdfinfo "$f" | grep -E "Title|Author|Creator|Subject|CreationDate"; done
```


=== Google-Dorks (Suchoperatoren)
#emph[Hinweis:] Die folgenden Operatoren funktionieren sowohl bei #strong[Google] als auch bei #strong[DuckDuckGo] und #strong[Bing] (falls eine Suchmaschine neue Seiten noch nicht vollständig indexiert hat, testen Sie alternativ eine der anderen Suchmaschinen oder navigieren Sie direkt über die Website). \
#table(
  columns: (1fr, 1fr, 1fr),
  table.header([#strong[Operator]], [#strong[Wirkung]], [#strong[Beispiel]]),
  [#raw("site:")], [Auf Domain/Host einschränken], [#raw("site:p-dev97.vercel.app")],
  [#raw("filetype:")], [Nach Dateityp filtern], [#raw("site:p-dev97.vercel.app filetype:pdf")],
  [#raw("intitle:")], [Begriff im Seitentitel], [#raw("site:p-dev97.vercel.app intitle:Projekte")],
  [#raw("inurl:")], [Begriff in der URL], [#raw("site:p-dev97.vercel.app inurl:blog")],
  [#raw("\"...\"")], [Exakte Wortgruppe], [#raw("\"Homelab Pulse\" \"p-dev97\"")],
  [#raw("-begriff")], [Begriff ausschließen], [#raw("site:p-dev97.vercel.app -Blog")],
)


=== Geolokalisierung & Webarchive
- #strong[Koordinaten prüfen:] #raw("https://www.openstreetmap.org/?mlat=51.1421&mlon=14.9927#map=16/51.1421/14.9927")
- #strong[Karten & Straßenansicht:] Google Maps, OpenStreetMap, Mapillary (#raw("https://www.mapillary.com/app/"))
- #strong[Historische Webseiten:] Wayback Machine (#raw("https://web.archive.org")) – URL oben eingeben und älteren Zeitstempel im Kalender wählen.

#v(4pt)
#line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))
#v(4pt)

== 3. Gestaffelte Hinweise pro Aufgabe

#emph[Nutzen Sie die Hinweise schrittweise von Stufe 1 bis Stufe 3, falls Sie hängen bleiben.] \

=== Aufgabe 1 – Username-OSINT & Spurenvergleich
- #strong[Stufe 1 (Denkanstoß):] Im Screenshot selbst steht noch keine Website. Viele Menschen verwenden denselben Benutzernamen auf mehreren Plattformen.
- #strong[Stufe 2 (Methode):] Führen Sie im Tool-Container #raw("sherlock hszg-troll97 --timeout 5") aus (oder nutzen Sie #raw("https://whatsmyname.app")) und prüfen Sie echte Treffer manuell im Browser (ignorieren Sie offensichtliche False Positives wie leere Foren/Cookie-Banner).
- #strong[Stufe 3 (Konkret):] Auf #strong[Hacker News] (#raw("https://news.ycombinator.com/user?id=hszg-troll97")) existiert ein echtes Profil, dessen #raw("about")-Feld auf #raw("https://p-dev97.vercel.app") verweist.

=== Aufgabe 2 – Google-Dorking & Website-Recherche
- #strong[Stufe 1 (Denkanstoß):] Schränken Sie Google zuerst mit #raw("site:") auf die gefundene Entwickler-Domain ein.
- #strong[Stufe 2 (Methode):] Kombinieren Sie #raw("site:p-dev97.vercel.app") mit #raw("filetype:pdf"), #raw("inurl:projects") und #raw("inurl:blog"). Prüfen Sie im Blog per Rechtsklick → #emph[Bildadresse kopieren] (oder DevTools → #emph[Netzwerk/Elemente]), von welchem Host die eingebetteten Bilder geladen werden.
- #strong[Stufe 3 (Konkret):] Auf #raw("/projects.html") liegt das GitHub-Repo (#raw("github.com/p-dev97/homelab-pulse")). Die eingebetteten Fotos auf #raw("/blog.html") stammen von #raw("https://gallery.timexspace.de/images/...") – unter der Root-URL #raw("https://gallery.timexspace.de") finden Sie die komplette Galerie mit allen 5 Originalbildern zum Download.

=== Aufgabe 3 – PDF- und Bildmetadaten
- #strong[Stufe 1 (Denkanstoß):] Nicht alle PDFs im Repository wurden mit derselben Software erstellt – prüfen Sie jedes einzelne Dokument.
- #strong[Stufe 2 (Methode):] Nutzen Sie #raw("pdfinfo") für alle Dateien in #raw("docs/*.pdf") und #raw("exiftool") für alle fünf Bilder von #raw("gallery.timexspace.de").
- #strong[Stufe 3 (Konkret):] In #raw("docs/project-report.pdf") steht im Feld #raw("Author") ein vollständiger Klarname (#raw("Peter Hans Paul")). Bei den Bildern enthalten #raw("01") und #raw("04") GPS-Daten und #raw("05") einen #raw("Artist")-Tag.

=== Aufgabe 4 – Geolokalisierung
- #strong[Stufe 1 (Denkanstoß):] Schauen Sie sich bei Bildern ohne GPS-Daten Straßenschilder, Türme, Brunnen und charakteristische Kuppeln genau an.
- #strong[Stufe 2 (Methode):] Rechnen Sie GPS-Koordinaten mit #raw("exiftool -n") in Dezimalgrad um und vergleichen Sie die Kartenposition mit dem tatsächlichen Bildinhalt.
- #strong[Stufe 3 (Konkret):] #raw("01") = Görlitz Neiße-Viadukt (GPS stimmt); #raw("02") = Görlitz Untermarkt (Schild + Rathausturm); #raw("03") = Zittau Markt (Rathaus + Marsbrunnen); #raw("04") = visuell Dresden (Frauenkirche/Elbe), aber die EXIF-GPS-Daten zeigen nach Hamburg (#raw("Software: ExifTool 12.76") → manipuliert!).

=== Aufgabe 5 – Historische Webseitenanalyse
- #strong[Stufe 1 (Denkanstoß):] Der Blogbeitrag vom 10.02.2026 erwähnt einen „Frühjahrsputz“ – ältere Versionen der Seite könnten noch archiviert sein.
- #strong[Stufe 2 (Methode):] Öffnen Sie #raw("https://web.archive.org") und suchen Sie nach #raw("https://p-dev97.vercel.app").
- #strong[Stufe 3 (Konkret):] Der ältere Snapshot (Stand Juni 2024) nennt im Abschnitt „Über mich“ das damalige Alter (27), die Region Görlitz, eine Beispiel-Mail (#raw("p.paul.dev@example.invalid")) und den Verein #strong[TTC Neiße-Spin Görlitz e.V.]

=== Aufgabe 6 – Abschließende Beweisquelle
- #strong[Stufe 1 (Denkanstoß):] Suchen Sie nach dem im Webarchiv gefundenen Vereinsnamen.
- #strong[Stufe 2 (Methode):] Öffnen Sie die Vereinswebsite (#raw("ttc-neisse-spin.vercel.app")) und prüfen Sie Turnierberichte sowie die Mannschaftsübersicht.
- #strong[Stufe 3 (Konkret):] Im Bericht zum „Herbstturnier 2025“ und in der 2. Mannschaft wird #strong[Peter Hans Paul] (seit 2023 im Verein) explizit genannt – das bestätigt die Spur aus #raw("project-report.pdf") und der Wayback Machine.
