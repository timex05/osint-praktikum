#!/usr/bin/env bash
# Reproduzierbares Lösungsskript für Lehrende (HSZG ITDS – OSINT-Praktikum)
# Demonstriert die automatisierte Metadaten-Extraktion aus den Live-Quellen via Docker-Tool-Container.
set -euo pipefail

GALLERY_URL="${GALLERY_URL:-https://gallery.timexspace.de}"
REPO_RAW_URL="${REPO_RAW_URL:-https://raw.githubusercontent.com/p-dev97/homelab-pulse/main/docs}"
TOOL_IMAGE="${TOOL_IMAGE:-ghcr.io/timex05/osint-lab-tools:latest}"
WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

if ! docker image inspect "$TOOL_IMAGE" >/dev/null 2>&1; then
  TOOL_IMAGE="osint-lab-tools:latest"
fi

echo "=== [1/2] Lade PDF-Dokumente aus GitHub-Repo & prüfe mit pdfinfo ==="
for pdf in architecture.pdf installation.pdf project-report.pdf documentation.pdf; do
  curl -fsSL "$REPO_RAW_URL/$pdf" -o "$WORK_DIR/$pdf"
done

docker run --rm -v "$WORK_DIR:/work" -w /work "$TOOL_IMAGE" bash -c '
  for f in *.pdf; do
    echo "--- $f ---"
    pdfinfo "$f" | grep -E "Title|Author|Creator|Subject|Keywords|CreationDate" || true
  done
'

echo ""
echo "=== [2/2] Lade Originalbilder von $GALLERY_URL & prüfe mit exiftool ==="
for img in 01_viadukt_abend.jpg 02_untermarkt_turm.jpg 03_zittau_markt.jpg 04_dresden_elbe.jpg 05_homelab_rack.jpg; do
  curl -fsSL "$GALLERY_URL/images/$img" -o "$WORK_DIR/$img"
done

docker run --rm -v "$WORK_DIR:/work" -w /work "$TOOL_IMAGE" \
  bash -c 'exiftool -FileName -Make -Model -Artist -Software -DateTimeOriginal -GPSPosition -n *.jpg'
