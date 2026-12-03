#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="osint-lab-tools:latest"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK_DIR="${1:-$PWD/workspace}"

mkdir -p "$WORK_DIR"

if ! docker image inspect "$IMAGE_NAME" >/dev/null 2>&1; then
  echo "[*] Baue schlanken OSINT-Tool-Container ($IMAGE_NAME)..."
  docker build -t "$IMAGE_NAME" "$SCRIPT_DIR"
fi

echo "[*] Starte OSINT-Tool-Container."
echo "[*] Lokaler Arbeitsordner gemountet unter /work -> $WORK_DIR"
echo "[*] Verfügbare Werkzeuge: exiftool, pdfinfo, pdftotext, curl, wget, jq, file, python3"
echo "[*] Beenden mit 'exit' (Container wird danach automatisch entfernt)."
echo ""

exec docker run --rm -it \
  -v "$WORK_DIR:/work" \
  -w /work \
  "$IMAGE_NAME"
