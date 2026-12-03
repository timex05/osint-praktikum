#!/usr/bin/env bash
# Geführtes Vercel-Deployment inkl. Wayback-Machine-Workflow (v1 -> Archive -> v2)
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export PATH="$HOME/.local/share/mise/shims:$PATH"

if ! vercel whoami >/dev/null 2>&1; then
  echo "[!] Vercel CLI ist noch nicht eingeloggt. Bitte zuerst ausführen:"
  echo "    vercel login"
  exit 1
fi

echo "=== [1/4] Deploye Entwicklerwebsite v1 (historischer Stand 2024) auf Vercel ==="
(cd "$ROOT/sites/developer-website-v1" && vercel --prod --yes --name p-dev97)

echo ""
echo "=== [2/4] Archiviere v1 in der echten Wayback Machine ==="
echo "Öffne im Browser: https://web.archive.org/save/https://p-dev97.vercel.app"
echo "(Oder wir stoßen den Save-Request direkt an...)"
curl -sS -I "https://web.archive.org/save/https://p-dev97.vercel.app" | head -n 5 || true
read -rp "Drücke [ENTER], sobald der v1-Snapshot auf https://web.archive.org/web/*/https://p-dev97.vercel.app sichtbar ist..."

echo ""
echo "=== [3/4] Update Entwicklerwebsite auf v2 (bereinigte Live-Version) auf Vercel ==="
(cd "$ROOT/sites/developer-website" && vercel --prod --yes --name p-dev97)

echo ""
echo "=== [4/4] Deploye Vereinswebsite (TTC Neiße-Spin Görlitz e.V.) auf Vercel ==="
(cd "$ROOT/sites/club-website" && vercel --prod --yes --name ttc-neisse-spin)

echo ""
echo "[OK] Alle Vercel-Deployments abgeschlossen!"
echo "Tipp: Reiche https://p-dev97.vercel.app/sitemap.xml direkt in der Google Search Console ein."
