#import "template.typ": osint_doc, answer_line, callout
#show: osint_doc.with(title: "Lösungshinweise")

= OSINT-Praktikum – Lösungshinweise

#strong[Gestaffelte Hilfestellungen zu den Aufgaben 1–6] #emph[(ohne Punkteabzug)] \
#emph[Nutzen Sie die Hinweise schrittweise von Stufe 1 bis Stufe 3, falls Sie hängen bleiben.]

#v(4pt)
#line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))
#v(4pt)

=== Aufgabe 1 – Username-OSINT & Spurenvergleich
- #strong[Stufe 1 (Denkanstoß):] Viele Menschen verwenden denselben Benutzernamen auf mehreren Plattformen.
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
