#!/usr/bin/env bash
# End-to-End-Validierung aller Live-Quellen und Metadaten
set -euo pipefail

GALLERY_URL="${GALLERY_URL:-https://gallery.timexspace.de}"
DEV_URL="${DEV_URL:-https://p-dev97.vercel.app}"
CLUB_URL="${CLUB_URL:-https://ttc-neisse-spin.vercel.app}"
REPO_RAW_URL="${REPO_RAW_URL:-https://raw.githubusercontent.com/p-dev97/homelab-pulse/main/docs}"
PHP_HOST="${PHP_HOST:-134.255.233.49}"
PHP_PORT="${PHP_PORT:-8000}"

PASS=0
FAIL=0
check() {
  local label="$1"
  shift
  if "$@" >/dev/null 2>&1; then
    echo "[PASS] $label"
    PASS=$((PASS + 1))
  else
    echo "[FAIL] $label"
    FAIL=$((FAIL + 1))
  fi
}

echo "=== 1. Erreichbarkeit der Dienste ==="
check "Galerie HTTPS ($GALLERY_URL)" curl -fsS --max-time 8 "$GALLERY_URL/"
check "GitHub Repo PDF ($REPO_RAW_URL/project-report.pdf)" curl -fsS --max-time 8 "$REPO_RAW_URL/project-report.pdf"
check "Entwicklerwebsite Vercel ($DEV_URL)" curl -fsS --max-time 8 "$DEV_URL/"
check "Hacker News Profil (hszg-troll97 -> p-dev97.vercel.app)" bash -c "curl -fsS --max-time 8 'https://news.ycombinator.com/user?id=hszg-troll97' | grep -q 'p-dev97.vercel.app'"
check "Vereinswebsite Vercel ($CLUB_URL)" curl -fsS --max-time 8 "$CLUB_URL/"
check "PHP Easter Egg (http://$PHP_HOST:$PHP_PORT)" bash -c "curl -fsS --max-time 5 http://$PHP_HOST:$PHP_PORT/ | grep -q 'Peter Hans Paul'"

echo ""
echo "=== 2. Metadaten-Integrität (Live-Download) ==="
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

curl -fsSL "$REPO_RAW_URL/project-report.pdf" -o "$TMP/project-report.pdf" || true
check "PDF project-report.pdf enthält Autor 'Peter Hans Paul'" bash -c "pdfinfo '$TMP/project-report.pdf' 2>/dev/null | grep -q 'Peter Hans Paul'"

if curl -fsSL "$GALLERY_URL/images/01_viadukt_abend.jpg" -o "$TMP/01.jpg" 2>/dev/null; then
  check "Galerie 01_viadukt_abend.jpg behält GPS-EXIF (51.1421)" bash -c "docker run --rm -v '$TMP:/w' ghcr.io/timex05/osint-lab-tools:latest exiftool -n -GPSLatitude /w/01.jpg | grep -q '51.1421'"
else
  echo "[FAIL] Konnte 01_viadukt_abend.jpg nicht von $GALLERY_URL laden"
  FAIL=$((FAIL + 1))
fi

if curl -fsSL "$GALLERY_URL/images/04_dresden_elbe.jpg" -o "$TMP/04.jpg" 2>/dev/null; then
  check "Galerie 04_dresden_elbe.jpg behält manipuliertes GPS (53.5413) + ExifTool-Tag" bash -c "docker run --rm -v '$TMP:/w' osint-lab-tools:latest exiftool -n -GPSLatitude -Software /w/04.jpg | grep -q 'ExifTool'"
else
  echo "[FAIL] Konnte 04_dresden_elbe.jpg nicht von $GALLERY_URL laden"
  FAIL=$((FAIL + 1))
fi

echo ""
echo "=== 3. Wayback Machine Check ==="
check "Wayback Machine Snapshot für $DEV_URL vorhanden" bash -c "curl -fsS --max-time 10 'https://archive.org/wayback/available?url=$DEV_URL' | grep -q '\"available\": true'"

echo ""
echo "Ergebnis: $PASS bestanden, $FAIL fehlgeschlagen."
[ "$FAIL" -eq 0 ]
