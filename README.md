# OSINT-Praktikum – Operation Digital Footprint (HSZG)

Praktikum für die Lehrveranstaltung **IT-Sicherheit und Datenschutz** (Bachelor, WS 2026/2027, Hochschule Zittau/Görlitz, Raum A304).

- **Dauer:** 40–60 Minuten (Standard: ca. 50–55 Minuten)
- **Schwerpunkte:** Metadatenanalyse (`exiftool`, `pdfinfo`), Google-Dorks, Geolokalisierung, historische Webseitenanalyse (Wayback Machine) und Auswertung eines Beweispakets
- **Konzept:** Kein simuliertes Web, keine Portal-UI, keine Phishing-Simulation, keine Logins/Registrierungen für Studierende

---

## Architektur & Hosting-Aufteilung

| Komponente | Hosting | Zweck |
|---|---|---|
| **Persönliche Entwicklerwebsite** (`sites/developer-website` & `-v1`) | **Vercel** (`p-dev97.vercel.app`) | Aufgabe 2 (Google-Dorks) & Aufgabe 5 (Wayback Machine: v1 archiviert → v2 live) |
| **Fiktiver Tischtennisverein** (`sites/club-website`) | **Vercel** (`ttc-neisse-spin.vercel.app`) | Aufgabe 6 (unabhängige Bestätigungsquelle) |
| **Öffentliches GitHub-Repo** (`repo-template/homelab-pulse`) | **GitHub** (`github.com/p-dev97/homelab-pulse`) | Aufgabe 2 & 3 (4 echte PDFs mit unterschiedlichen Metadaten) |
| **Bildergalerie** (`sites/gallery`) | **Eigener Server (`netboy`)** via Docker + Pangolin (`gallery.timexspace.de`) | Aufgabe 3 & 4 (unveränderte Original-JPEGs ohne EXIF-Stripping) |
| **PHP-Easter-Egg** (`sites/php-easter-egg`) | **Eigener Server (`netboy`)** via Docker plain auf Port `8000` | Optionales Easter Egg (Initialen Peter Hans Paul = PHP) |
| **OSINT-Tool-Container** (`tools/`) | **GHCR** (`ghcr.io/timex05/osint-lab-tools:latest`) | `exiftool`, `pdfinfo`, `jq`, `curl`, `wget`, `python3` für Raum A304 |

---

## Dokumente für Studierende & Lehrende (Typst)

- [`docs/Aufgabenblatt.typ`](docs/Aufgabenblatt.typ) / [`docs/Aufgabenblatt.pdf`](docs/Aufgabenblatt.pdf) – Ermittlungsauftrag, Ausgangsscreenshot, 6 Aufgaben & Steckbrief-Vorlage
- [`docs/Cheat_Sheet.typ`](docs/Cheat_Sheet.typ) / [`docs/Cheat_Sheet.pdf`](docs/Cheat_Sheet.pdf) – Tool-Referenz (Sherlock, ExifTool, pdfinfo), Google-Dorks & weiterführende OSINT-Links
- [`docs/Loesungshinweise.typ`](docs/Loesungshinweise.typ) / [`docs/Loesungshinweise.pdf`](docs/Loesungshinweise.pdf) – 3 gestaffelte Lösungshinweise pro Aufgabe
- `docs/Musterloesung.typ` / `.pdf` & `organizer-private/character.json` – **Nur lokal (per `.gitignore` nicht im öffentlichen Repo!)**
- [`scripts/build-docs.sh`](scripts/build-docs.sh) – Kompiliert alle `.typ`-Dateien direkt mit `typst compile` zu PDFs
- [`scripts/loesungsskript.sh`](scripts/loesungsskript.sh) – Reproduzierbares Lösungsskript für Lehrende

---

## Docker Images via GitHub Actions (GHCR)

Bei jedem Push auf `main` baut `.github/workflows/docker-images.yml` automatisch alle drei Images nach `ghcr.io/timex05/`:
- `ghcr.io/timex05/osint-lab-tools:latest`
- `ghcr.io/timex05/osint-gallery:latest`
- `ghcr.io/timex05/osint-php-easter-egg:latest`

---

## Deployment & Betrieb

### 1. Eigener Server (`ssh netboy`) – Galerie & PHP-Easter-Egg
```bash
docker compose pull && docker compose up -d
```

### 2. Vercel-Websites & Wayback-Machine-Workflow
```bash
vercel login
./scripts/deploy-vercel.sh
```
Das Skript deployt zuerst `sites/developer-website-v1` (Stand 2024), wartet auf den Snapshot in `web.archive.org`, updatet danach auf `sites/developer-website` (Stand 2026) und deployt anschließend `sites/club-website`.

### 3. Validierung
```bash
./scripts/validate.sh
```

---

## Nutzung & Labor-Reset in Raum A304

Studierende starten den Tool-Container ohne lokale Softwareinstallation (bindet das aktuelle Verzeichnis direkt nach `/work` ein):
```bash
docker run --rm -it -v "$PWD:/work" -w /work ghcr.io/timex05/osint-lab-tools:latest
```

**Reset nach dem Workshop:**
```bash
docker rmi ghcr.io/timex05/osint-lab-tools:latest 2>/dev/null || true
```
