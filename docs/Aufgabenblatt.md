# OSINT-Praktikum: Operation Digital Footprint

**Lehrveranstaltung:** IT-Sicherheit und Datenschutz (Bachelor, WS 2026/2027) – Hochschule Zittau/Görlitz (HSZG)  
**Raum:** A304 (Netz- und IT-Sicherheitslabor)  
**Bearbeitungszeit:** ca. 50–55 Minuten (inkl. Steckbrief & kurzer Auswertung)

---

## 1. Ermittlungsauftrag

Unter einem offiziellen Beitrag der Hochschule Zittau/Görlitz wurden beleidigende Kommentare durch den anonymen Account **`@hszg-troll97`** veröffentlicht. Ein Teil der Kommentare wurde kurz danach wieder gelöscht; der Hochschule liegt lediglich der untenstehende, gesicherte Screenshot vor.

**Ihre Aufgabe:** Prüfen Sie anhand ausschließlich öffentlich zugänglicher Quellen, ob sich eine mutmaßliche Verbindung zu einem Hauptaccount und einer dahinterstehenden Person plausibel belegen lässt. Dokumentieren Sie Ihre Ergebnisse sachlich in einer Ermittlungsakte (Steckbrief).

### Regeln & Recherchegrenzen
- **Nur passive OSINT-Recherche:** Keine Kontaktaufnahme, keine Login-Versuche, keine Accounts anlegen.
- **Keine echten unbeteiligten Personen untersuchen:** Alle Zielpersonen und Trainingsquellen in diesem Praktikum sind vollständig fiktiv.
- **Beweisqualität sauber trennen:** Kennzeichnen Sie jede Erkenntnis als **Bestätigt**, **Plausibel**, **Vermutung**, **Widersprüchlich** oder **Nicht belegbar**.
- **Keine unbegründete Schuldzuweisung:** Einzelne Indizien (z. B. gleiche Interessen) beweisen noch keine Identität.

### Werkzeug-Setup (Raum A304)
Für die Metadatenanalyse steht ein schlanker Docker-Container bereit (keine lokale Softwareinstallation nötig):
```bash
docker run --rm -it -v "$PWD/workspace:/work" -w /work ghcr.io/timex05/osint-lab-tools:latest
```
*(Alternativ lokal über `./tools/start-tools.sh`. Nach dem Praktikum genügt `exit` und das Löschen des Ordners `workspace/`.)*

---

## 2. Ausgangsmaterial (Beweisstück #01)

![Ausgangsscreenshot der gemeldeten Kommentare](../content/beweispaket/ausgangsscreenshot.png)

---

## 3. Aufgaben

### Aufgabe 1 – Username-OSINT & Spurenvergleich (ca. 6–8 Min.)
Analysieren Sie den Ausgangsscreenshot (`Beweisstück #01`) sorgfältig. Die Kommentare selbst enthalten noch keinen direkten Link.
1. Suchen Sie den Benutzernamen **`hszg-troll97`** plattformübergreifend mithilfe von **Sherlock** (im Docker-Tool-Container) oder **WhatsMyName** (`https://whatsmyname.app`).
2. Prüfen Sie die gemeldeten Treffer kritisch auf **False Positives** (z. B. Cookie-Banner oder Fehlerseiten mit HTTP 200) und identifizieren Sie das echte Profil von `hszg-troll97`.
3. Welche konkrete Website-URL und welcher mögliche Haupt-Alias lassen sich über dieses Profil finden? Prüfen Sie außerdem kritisch, ob `@m_keller_dev` aus dem Screenshot damit in Verbindung steht.

### Aufgabe 2 – Google-Dorking & Website-Recherche (ca. 7–8 Min.)
Untersuchen Sie die gefundene persönliche Entwicklerwebsite gezielt mithilfe von **Google-Dorks** (z. B. `site:`, `filetype:`, `intitle:`, `inurl:`, `"exakte Wortgruppe"`, `-Ausschluss`).
1. Welche Unterseiten, Projekte und PDF-Dokumente lassen sich gezielt über Suchoperatoren finden?
2. Finden Sie den Link zum **öffentlichen GitHub-Repository** und untersuchen Sie die auf der Website eingebetteten Bilder (z. B. über Bildadresse / Browser-DevTools), um den zugrunde liegenden **Medienserver bzw. die Bildergalerie** aufzuspüren.
3. Notieren Sie mindestens drei verwendete Dork-Abfragen und deren Treffer.

### Aufgabe 3 – PDF- und Bildmetadaten (ca. 8–10 Min.)
Laden Sie die PDF-Dokumente aus dem gefundenen GitHub-Repository sowie die Originalbilder aus der Bildergalerie in Ihren Ordner `workspace/` herunter und analysieren Sie diese im Tool-Container mit `pdfinfo` und `exiftool`.
1. **PDFs (`docs/*.pdf`):** Welche Autoren, Erstellungsprogramme und Zeitstempel enthalten die vier Dokumente? Welche neue, zentrale Information taucht in einem der PDFs auf?
2. **Bilder (`01` bis `05`):** Welche Kameramodelle, Zeitstempel, Software-Tags, Artist-Einträge und GPS-Koordinaten sind vorhanden – und wo fehlen sie?
3. Achten Sie auf Auffälligkeiten im Feld `Software` oder bei den Koordinaten!

### Aufgabe 4 – Geolokalisierung (ca. 8–10 Min.)
Überprüfen Sie die Aufnahmeorte der Bilder `01` bis `04` mithilfe von Karten- und Geodiensten (OpenStreetMap, Google Maps, Street View, Mapillary) sowie sichtbaren Bildmerkmalen (Architektur, Straßenschilder, Flüsse, Türme):
1. **Bild 01 (`01_viadukt_abend.jpg`):** Bestimmen Sie den genauen Ort anhand der GPS-Koordinaten und prüfen Sie ihn visuell auf der Karte.
2. **Bild 02 (`02_untermarkt_turm.jpg`) & Bild 03 (`03_zittau_markt.jpg`):** Beide Bilder enthalten keine GPS-Daten. Bestimmen Sie die öffentlichen Aufnahmeorte rein visuell.
3. **Bild 04 (`04_dresden_elbe.jpg`):** Vergleichen Sie die ausgelesenen GPS-Koordinaten mit dem tatsächlich sichtbaren Motiv. Welcher Widerspruch entsteht – und welche OSINT-Lehre ziehen Sie daraus?

### Aufgabe 5 – Historische Webseitenanalyse (ca. 5 Min.)
Im Blog der Entwicklerwebsite deutet ein Beitrag darauf hin, dass ältere persönliche Angaben entfernt wurden.
1. Prüfen Sie die URL der Entwicklerwebsite in der **Wayback Machine** (`https://web.archive.org`).
2. Vergleichen Sie den älteren archivierten Stand mit der aktuellen Live-Version.
3. Welche entfernten Informationen (Alter, Region, Verein, Kontakt) kommen zum Vorschein? Passt die Altersangabe zum Archivierungsdatum?

### Aufgabe 6 – Abschließende Beweisquelle (ca. 4–5 Min.)
Recherchieren Sie den im historischen Webarchiv gefundenen **Tischtennisverein**.
1. Prüfen Sie die Vereinswebsite (Mannschaftsübersicht und Turnierberichte).
2. Welche bisher gefundenen Informationen (Name, Stadt, Hobby, Zeitraum) werden durch diese unabhängige Quelle bestätigt?

*(Optional für Schnelle: Auf einem der Bilder und im HTML-Quelltext der Entwicklerwebsite versteckt sich ein dezenter Hinweis auf einen kleinen Dienst mit den Initialen der Hauptperson.)*

---

## 4. Ermittlungsakte / Steckbrief (Vorlage zum Ausfüllen)

| Feld | Erkenntnis | Quelle (URL / Datei) | Status *(Bestätigt / Plausibel / Vermutung / Widersprüchlich / Offen)* |
|---|---|---|---|
| **Fallnummer** | HSZG-OSINT-2026-01 | Aufgabenblatt | Bestätigt |
| **Anonymer Account** | | | |
| **Vermuteter Haupt-Alias** | | | |
| **Fiktiver Klarname** | | | |
| **Alter / Geburtsjahr** | | | |
| **Wohnort (Stadtebene)** | | | |
| **Persönliche Website** | | | |
| **GitHub-Repository** | | | |
| **Projekte & Interessen** | | | |
| **Vereinszugehörigkeit** | | | |
| **Verifizierte Aufnahmeorte** | | | |
| **Falsche Spur(en)** | | | |
| **Widersprüche (z. B. EXIF)** | | | |

### Abschließende Bewertung & Reflexion
1. **Bewertung der Beweislage:** Was lässt sich mit hoher Sicherheit belegen – und wo bleiben Lücken (z. B. tatsächliche Urheberschaft des anonymen Kommentars)?
2. **Reflexion:** Welche einzelne unachtsame Preisgabe war im Nachhinein der größte „Domino-Stein“? Wie hätte die Person diesen digitalen Fußabdruck vermeiden können?
