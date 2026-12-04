# OSINT-Praktikum: Operation Digital Footprint

**Lehrveranstaltung:** IT-Sicherheit und Datenschutz (Bachelor, WS 2026/2027) – Hochschule Zittau/Görlitz (HSZG)  
**Raum:** A304 (Netz- und IT-Sicherheitslabor)  
**Bearbeitungszeit:** ca. 50–55 Minuten

---

## 1. Ermittlungsauftrag

Unter einem offiziellen Beitrag der Hochschule Zittau/Görlitz wurden beleidigende Kommentare durch den anonymen Account **`@hszg-troll97`** veröffentlicht. Die Kommentare und der Account wurden kurz danach wieder gelöscht; der Hochschule liegt lediglich der untenstehende, gesicherte Screenshot vor.

**Ihre Aufgabe:** Prüfen Sie anhand ausschließlich öffentlich zugänglicher Quellen, ob sich eine mutmaßliche Verbindung zu einer dahinterstehenden Person plausibel belegen lässt. Dokumentieren Sie Ihre Ergebnisse sachlich in einer Ermittlungsakte (Steckbrief).

### Regeln & Recherchegrenzen
- **Nur passive OSINT-Recherche:** Keine Kontaktaufnahme, keine Login-Versuche, keine Accounts anlegen.
- **Keine echten unbeteiligten Personen untersuchen:** Alle Zielpersonen und Trainingsquellen in diesem Praktikum sind vollständig fiktiv.
- **Beweisqualität sauber trennen:** Kennzeichnen Sie jede Erkenntnis als **Bestätigt**, **Plausibel**, **Vermutung**, **Widersprüchlich** oder **Nicht belegbar**.


### Werkzeug-Setup (Raum A304)
Für die Metadatenanalyse steht ein schlanker Docker-Container bereit (keine lokale Softwareinstallation nötig):
```bash
docker run --rm -it -v "$PWD/workspace:/work" -w /work ghcr.io/timex05/osint-lab-tools:latest
```

---

## 2. Ausgangsmaterial (Beweisstück #01)

![Ausgangsscreenshot der gemeldeten Kommentare](../content/beweispaket/ausgangsscreenshot.png)

---

## 3. Aufgaben

### Aufgabe 1 – Username-OSINT & Spurenvergleich (ca. 6–8 Min.)
1. Analysieren Sie den Ausgangsscreenshot (`Beweisstück #01`) sorgfältig. Lesen Sie zwischen den Zeilen – was fällt Ihnen auf?

   `__________________________________________________________________________`

2. Prüfen Sie den Accountnamen: Gibt es den Namen auf anderen Plattformen?

   Andere Plattformen: `______________________________________________________`

3. Prüfen Sie die gemeldeten Treffer kritisch auf **False Positives** (z. B. Cookie-Banner oder Fehlerseiten mit HTTP 200) und identifizieren Sie das echte Profil von `hszg-troll97`.

   | Positiv | False Positiv |
   |---|---|
   | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; |

4. Steht der Account mit einem anderen Account in Verbindung?

   `__________________________________________________________________________`

5. Wie lassen sich die Accounts korrelieren?

   `__________________________________________________________________________`



### Aufgabe 2 – Google-Dorking & Website-Recherche (ca. 7–8 Min.)
1. Untersuchen Sie die Accounts, die Sie gefunden haben: Wie lautet die URL der persönlichen Website der Zielperson?

   `__________________________________________________________________________`

2. Untersuchen Sie die gefundene persönliche Website gezielt. Welche Unterseiten, Projekte und Dokumente lassen sich finden?

   | Verwendeter Google-Dork | Gefundene URL / Treffer |
   |---|---|
   | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; |

3. Auf welche externen Plattformen bzw. Repositories verweist die Website?

   `__________________________________________________________________________`

4. Prüfen Sie die auf der Website eingebetteten Medien/Bilder genauer: Von welcher Domain werden sie geladen – und was entdecken Sie dort?

   Medien-Domain / Fund: `____________________________________________________`

### Aufgabe 3 – PDF- und Bildmetadaten (ca. 8–10 Min.)
1. Laden Sie die gefundenen PDF-Dokumente herunter und analysieren Sie deren Metadaten. Welche Autoren, Erstellungsprogramme und Auffälligkeiten zeigen sich?

   | PDF-Datei | Autor | Software / Creator | Auffälligkeit |
   |---|---|---|---|
   | &nbsp; | &nbsp; | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; | &nbsp; | &nbsp; |

2. Laden Sie die Originalbilder herunter und lesen Sie die Bildmetadaten aus. Welche Kamera-, Software-, Artist- und GPS-Daten sind vorhanden – und wo fehlen Angaben?

   | Bilddatei | Kamera / Software | GPS-Koordinaten | Besonderheit |
   |---|---|---|---|
   | &nbsp; | &nbsp; | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; | &nbsp; | &nbsp; |

3. Welche neue, zentrale Erkenntnis ergibt sich aus den Metadaten – und fällt Ihnen ein möglicher Widerspruch auf?

   `__________________________________________________________________________`

### Aufgabe 4 – Geolokalisierung (ca. 8–10 Min.)
1. Bestimmen Sie die öffentlichen Aufnahmeorte der Bilder mithilfe von GPS-Daten, Karten-/Geodiensten und sichtbaren Bildmerkmalen (Architektur, Schilder, Umgebung).

   | Bilddatei | Ermittelter Ort | Methode (GPS / Visuell) | Bestätigt? |
   |---|---|---|---|
   | &nbsp; | &nbsp; | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; | &nbsp; | &nbsp; |

2. Vergleichen Sie bei Bildern mit GPS-Daten die Koordinaten mit dem tatsächlich sichtbaren Motiv. Welcher Widerspruch entsteht – und welche OSINT-Lehre ziehen Sie daraus?

   `__________________________________________________________________________`

### Aufgabe 5 – Historische Webseitenanalyse (ca. 5 Min.)
1. Gibt es Hinweise darauf, dass persönliche Angaben auf der Website entfernt wurden? Prüfen Sie historische Stände der Website.

   Archiv-Quelle / Zeitstempel: `_____________________________________________`

2. Welche entfernten Informationen kommen im Vergleich zur aktuellen Live-Version zum Vorschein?

   | Kategorie (z. B. Name, Alter, Ort, Verein, Kontakt) | Archivierter Stand | Aktuelle Seite |
   |---|---|---|
   | &nbsp; | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; | &nbsp; |
   | &nbsp; | &nbsp; | &nbsp; |

3. Sind die historischen Angaben zeitlich konsistent (z. B. Altersangabe im Vergleich zum Datum)?

   `__________________________________________________________________________`

### Aufgabe 6 – Abschließende Beweisquelle (ca. 4–5 Min.)
1. Recherchieren Sie die im vorherigen Schritt entdeckte Organisation bzw. Vereinszugehörigkeit. Welche Website oder Berichte lassen sich finden?

   Quelle / URL: `____________________________________________________________`

2. Welche bisher gesammelten Erkenntnisse (Name, Ort, Hobby, Zeitraum) werden durch diese unabhängige Quelle bestätigt?

   `__________________________________________________________________________`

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
| **Widersprüche (z. B. EXIF)** | | | |

### Abschließende Bewertung & Reflexion
1. **Bewertung der Beweislage:** Was lässt sich mit hoher Sicherheit belegen – und wo bleiben Lücken (z. B. tatsächliche Urheberschaft des anonymen Kommentars)?

   `__________________________________________________________________________`

   `__________________________________________________________________________`

2. **Reflexion:** Welche einzelne unachtsame Preisgabe war im Nachhinein der größte „Domino-Stein“? Wie hätte die Person diesen digitalen Fußabdruck vermeiden können?

   `__________________________________________________________________________`

   `__________________________________________________________________________`
