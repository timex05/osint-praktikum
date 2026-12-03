#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAW_DIR="$ROOT_DIR/content/raw_images"
GALLERY_IMG_DIR="$ROOT_DIR/sites/gallery/images"
REPO_DOCS_DIR="$ROOT_DIR/repo-template/homelab-pulse/docs"

echo "[1/3] Generiere PDF-Dokumente und Ausgangsscreenshot..."
python3 "$ROOT_DIR/scripts/build_assets.py"

echo "[2/3] Kopiere Rohbilder in Galerie-Verzeichnis..."
mkdir -p "$GALLERY_IMG_DIR"
cp "$RAW_DIR/01_viadukt_abend.jpg" "$GALLERY_IMG_DIR/"
cp "$RAW_DIR/02_untermarkt_turm.jpg" "$GALLERY_IMG_DIR/"
cp "$RAW_DIR/03_zittau_markt.jpg" "$GALLERY_IMG_DIR/"
cp "$RAW_DIR/04_dresden_elbe.jpg" "$GALLERY_IMG_DIR/"
cp "$RAW_DIR/05_homelab_rack.jpg" "$GALLERY_IMG_DIR/"

echo "[3/3] Setze EXIF-, GPS- und PDF-Metadaten reproduzierbar via osint-lab-tools..."
docker run --rm \
  -v "$ROOT_DIR:/proj" \
  osint-lab-tools:latest bash -euo pipefail -c '
    G="/proj/sites/gallery/images"
    D="/proj/repo-template/homelab-pulse/docs"

    # Alle vorhandenen Metadaten zuerst sauber entfernen
    exiftool -overwrite_original -all= "$G"/*.jpg

    # 01: Görlitz Neiße-Viadukt -> ECHTE GPS-Metadaten
    exiftool -overwrite_original \
      -Make="Google" -Model="Pixel 8" \
      -DateTimeOriginal="2025:09:14 18:42:11" \
      -CreateDate="2025:09:14 18:42:11" \
      -GPSLatitude="51.1619" -GPSLatitudeRef="N" \
      -GPSLongitude="15.0022" -GPSLongitudeRef="E" \
      -GPSAltitude="192" -GPSAltitudeRef="Above Sea Level" \
      -ImageDescription="Abendstimmung am Viadukt" \
      "$G/01_viadukt_abend.jpg"

    # 02: Görlitz Untermarkt -> KEINE GPS-Daten, visuell geolokalisierbar
    exiftool -overwrite_original \
      -Make="Canon" -Model="Canon EOS M50" \
      -DateTimeOriginal="2025:10:03 14:15:22" \
      -CreateDate="2025:10:03 14:15:22" \
      -ImageDescription="Nachmittagsspaziergang Altstadt" \
      "$G/02_untermarkt_turm.jpg"

    # 03: Zittau Markt -> KEINE GPS-Daten, minimale Metadaten
    exiftool -overwrite_original \
      -DateTimeOriginal="2025:10:11 15:28:04" \
      -Software="GIMP 2.10.38" \
      "$G/03_zittau_markt.jpg"

    # 04: Dresden Frauenkirche/Elbe -> WIDERSPRÜCHLICHE GPS-Metadaten (zeigt Hamburg!)
    exiftool -overwrite_original \
      -Make="Apple" -Model="iPhone 15" \
      -DateTimeOriginal="2025:08:22 11:05:49" \
      -GPSLatitude="53.5413" -GPSLatitudeRef="N" \
      -GPSLongitude="9.9841" -GPSLongitudeRef="E" \
      -Software="ExifTool 12.76" \
      -Comment="Wochenendausflug an die Elbe" \
      "$G/04_dresden_elbe.jpg"

    # 05: Homelab-Rack -> Keine GPS-Daten, Alias im Artist-Tag
    exiftool -overwrite_original \
      -Make="Google" -Model="Pixel 8" \
      -DateTimeOriginal="2025:11:01 21:33:10" \
      -Artist="p-dev97" \
      -ImageDescription="Homelab Rack Update Nov 2025" \
      "$G/05_homelab_rack.jpg"

    # PDF-Metadaten setzen
    exiftool -overwrite_original \
      -Title="Homelab Pulse - System Architecture" \
      -Author="p-dev97" \
      -Creator="LibreOffice 24.2" \
      -Subject="Homelab Monitoring Architecture" \
      -CreateDate="2025:10:12 19:20:00+02:00" \
      "$D/architecture.pdf"

    exiftool -overwrite_original \
      -Title="Homelab Pulse - Installation Guide" \
      -Author="Admin" \
      -Creator="pandoc 3.1" \
      -CreateDate="2025:10:15 10:05:00+02:00" \
      "$D/installation.pdf"

    exiftool -overwrite_original \
      -Title="Homelab Pulse - Projektbericht 2025" \
      -Author="Peter Hans Paul" \
      -Creator="TeX Live 2025 / pdfTeX" \
      -Subject="Docker Monitoring & Self-Hosting" \
      -Keywords="Homelab, Docker, Linux, Görlitz" \
      -CreateDate="2025:11:02 22:14:33+01:00" \
      "$D/project-report.pdf"

    exiftool -overwrite_original \
      -Title="Homelab Pulse - API & Configuration Reference" \
      -Author="" \
      -Creator="Chromium" \
      -CreateDate="2025:11:04 08:40:00+01:00" \
      "$D/documentation.pdf"

    echo "=== EXIF CHECK ==="
    exiftool -FileName -Make -Model -Artist -Software -DateTimeOriginal -GPSPosition "$G"/*.jpg
    echo "=== PDFINFO CHECK ==="
    for f in "$D"/*.pdf; do
      echo "--- $(basename "$f") ---"
      pdfinfo "$f" | grep -E "Title|Author|Creator|Subject|CreationDate" || true
    done
  '
