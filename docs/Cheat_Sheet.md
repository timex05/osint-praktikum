# OSINT-Praktikum – Cheat Sheet & Gestaffelte Hinweise

**Kurzreferenz für Werkzeuge, Befehle und schrittweise Hilfestellungen** *(ohne Punkteabzug)*

---

## 1. Docker-Tool-Container starten (Raum A304)

```bash
# Container mit lokalem Arbeitsordner starten
mkdir -p workspace
docker run --rm -it -v "$PWD/workspace:/work" -w /work ghcr.io/timex05/osint-lab-tools:latest
```

### Dateien herunterladen (`curl` / `wget`)
```bash
# Einzelne Datei herunterladen (Original unverändert speichern)
curl -LO https://gallery.timexspace.de/images/01_viadukt_abend.jpg

# Mehrere Dateien oder GitHub-PDFs herunterladen
wget https://raw.githubusercontent.com/timex05/homelab-pulse/main/docs/project-report.pdf
```

---

## 2. Befehlsreferenz

### ExifTool (Bild- und PDF-Metadaten)
```bash
# Alle Metadaten einer Datei anzeigen
exiftool 01_viadukt_abend.jpg

# Wichtige Felder kompakt über alle Bilder ausgeben
exiftool -FileName -Make -Model -Artist -Software -DateTimeOriginal -GPSPosition *.jpg

# GPS-Koordinaten im Dezimalformat (direkt für OSM / Google Maps)
exiftool -n -GPSLatitude -GPSLongitude 01_viadukt_abend.jpg
```

### pdfinfo (PDF-Metadaten)
```bash
# Metadaten eines PDFs auslesen
pdfinfo project-report.pdf

# Alle PDFs im Ordner kompakt prüfen
for f in *.pdf; do echo "=== $f ==="; pdfinfo "$f" | grep -E "Title|Author|Creator|Subject|CreationDate"; done
```

### Google-Dorks (Suchoperatoren)
| Operator | Wirkung | Beispiel |
|---|---|---|
| `site:` | Auf Domain/Host einschränken | `site:p-dev97.vercel.app` |
| `filetype:` | Nach Dateityp filtern | `site:p-dev97.vercel.app filetype:pdf` |
| `intitle:` | Begriff im Seitentitel | `site:p-dev97.vercel.app intitle:Projekte` |
| `inurl:` | Begriff in der URL | `site:p-dev97.vercel.app inurl:blog` |
| `"..."` | Exakte Wortgruppe | `"Homelab Pulse" "p-dev97"` |
| `-begriff` | Begriff ausschließen | `site:p-dev97.vercel.app -Blog` |

### Geolokalisierung & Webarchive
- **Koordinaten prüfen:** `https://www.openstreetmap.org/?mlat=51.1619&mlon=15.0022#map=16/51.1619/15.0022`
- **Karten & Straßenansicht:** Google Maps, OpenStreetMap, Mapillary (`https://www.mapillary.com/app/`)
- **Historische Webseiten:** Wayback Machine (`https://web.archive.org`) – URL oben eingeben und älteren Zeitstempel im Kalender wählen.

---

## 3. Gestaffelte Hinweise pro Aufgabe

*Nutzen Sie die Hinweise schrittweise von Stufe 1 bis Stufe 3, falls Sie hängen bleiben.*

### Aufgabe 1 – Einstieg & Spurenvergleich
- **Stufe 1 (Denkanstoß):** Lesen Sie nicht nur den ersten Kommentar, sondern auch die gelöschte Antwort weiter unten im Screenshot genau.
- **Stufe 2 (Methode):** Vergleichen Sie Projektname, Hobby-Emoji und genannte Domain – trennen Sie dabei klar zwischen `@zittau_kritik97` und `@m_keller_dev`.
- **Stufe 3 (Konkret):** `@zittau_kritik97` nennt im zweiten Kommentar direkt `p-dev97.vercel.app` und das Projekt `homelab-pulse`. `@m_keller_dev` teilt nur ähnliche Interessen (falsche Spur).

### Aufgabe 2 – Google-Dorking & Website-Recherche
- **Stufe 1 (Denkanstoß):** Schränken Sie Google zuerst mit `site:` auf die gefundene Entwickler-Domain ein.
- **Stufe 2 (Methode):** Kombinieren Sie `site:p-dev97.vercel.app` mit `filetype:pdf`, `inurl:projects` und `inurl:blog`. Prüfen Sie im Blog per Rechtsklick → *Bildadresse kopieren* (oder DevTools → *Netzwerk/Elemente*), von welchem Host die eingebetteten Bilder geladen werden.
- **Stufe 3 (Konkret):** Auf `/projects.html` liegt das GitHub-Repo (`github.com/timex05/homelab-pulse`). Die eingebetteten Fotos auf `/blog.html` stammen von `https://gallery.timexspace.de/images/...` – unter der Root-URL `https://gallery.timexspace.de` finden Sie die komplette Galerie mit allen 5 Originalbildern zum Download.

### Aufgabe 3 – PDF- und Bildmetadaten
- **Stufe 1 (Denkanstoß):** Nicht alle PDFs im Repository wurden mit derselben Software erstellt – prüfen Sie jedes einzelne Dokument.
- **Stufe 2 (Methode):** Nutzen Sie `pdfinfo` für alle Dateien in `docs/*.pdf` und `exiftool` für alle fünf Bilder von `gallery.timexspace.de`.
- **Stufe 3 (Konkret):** In `docs/project-report.pdf` steht im Feld `Author` ein vollständiger Klarname (`Peter Hans Paul`). Bei den Bildern enthalten `01` und `04` GPS-Daten und `05` einen `Artist`-Tag.

### Aufgabe 4 – Geolokalisierung
- **Stufe 1 (Denkanstoß):** Schauen Sie sich bei Bildern ohne GPS-Daten Straßenschilder, Türme, Brunnen und charakteristische Kuppeln genau an.
- **Stufe 2 (Methode):** Rechnen Sie GPS-Koordinaten mit `exiftool -n` in Dezimalgrad um und vergleichen Sie die Kartenposition mit dem tatsächlichen Bildinhalt.
- **Stufe 3 (Konkret):** `01` = Görlitz Neiße-Viadukt (GPS stimmt); `02` = Görlitz Untermarkt (Schild + Rathausturm); `03` = Zittau Markt (Rathaus + Marsbrunnen); `04` = visuell Dresden (Frauenkirche/Elbe), aber die EXIF-GPS-Daten zeigen nach Hamburg (`Software: ExifTool 12.76` → manipuliert!).

### Aufgabe 5 – Historische Webseitenanalyse
- **Stufe 1 (Denkanstoß):** Der Blogbeitrag vom 10.02.2026 erwähnt einen „Frühjahrsputz“ – ältere Versionen der Seite könnten noch archiviert sein.
- **Stufe 2 (Methode):** Öffnen Sie `https://web.archive.org` und suchen Sie nach `https://p-dev97.vercel.app`.
- **Stufe 3 (Konkret):** Der ältere Snapshot (Stand Juni 2024) nennt im Abschnitt „Über mich“ das damalige Alter (27), die Region Görlitz, eine Beispiel-Mail (`p.paul.dev@example.invalid`) und den Verein **TTC Neiße-Spin Görlitz e.V.**

### Aufgabe 6 – Abschließende Beweisquelle
- **Stufe 1 (Denkanstoß):** Suchen Sie nach dem im Webarchiv gefundenen Vereinsnamen.
- **Stufe 2 (Methode):** Öffnen Sie die Vereinswebsite (`ttc-neisse-spin.vercel.app`) und prüfen Sie Turnierberichte sowie die Mannschaftsübersicht.
- **Stufe 3 (Konkret):** Im Bericht zum „Herbstturnier 2025“ und in der 2. Mannschaft wird **Peter Hans Paul** (seit 2023 im Verein) explizit genannt – das bestätigt die Spur aus `project-report.pdf` und der Wayback Machine.
