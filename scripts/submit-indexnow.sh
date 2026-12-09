#!/usr/bin/env bash
# Reicht alle Live-URLs von p-dev97.vercel.app und ttc-neisse-spin.vercel.app
# per IndexNow (Bing, DuckDuckGo, Yandex, Seznam, Naver) ein.
set -euo pipefail

KEY="8f4b2e91c7a64d3e9b10f52a6c8e4d71"

echo "=== [1/2] IndexNow Submission: p-dev97.vercel.app ==="
curl -sS -w "\nHTTP %{http_code}\n" -X POST "https://api.indexnow.org/indexnow" \
  -H "Content-Type: application/json; charset=utf-8" \
  -d "{
    \"host\": \"p-dev97.vercel.app\",
    \"key\": \"${KEY}\",
    \"keyLocation\": \"https://p-dev97.vercel.app/${KEY}.txt\",
    \"urlList\": [
      \"https://p-dev97.vercel.app/\",
      \"https://p-dev97.vercel.app/about.html\",
      \"https://p-dev97.vercel.app/projects.html\",
      \"https://p-dev97.vercel.app/blog.html\",
      \"https://p-dev97.vercel.app/downloads/homelab-checklist.pdf\"
    ]
  }"

echo ""
echo "=== [2/2] IndexNow Submission: ttc-neisse-spin.vercel.app ==="
curl -sS -w "\nHTTP %{http_code}\n" -X POST "https://api.indexnow.org/indexnow" \
  -H "Content-Type: application/json; charset=utf-8" \
  -d "{
    \"host\": \"ttc-neisse-spin.vercel.app\",
    \"key\": \"${KEY}\",
    \"keyLocation\": \"https://ttc-neisse-spin.vercel.app/${KEY}.txt\",
    \"urlList\": [
      \"https://ttc-neisse-spin.vercel.app/\"
    ]
  }"

echo ""
echo "[OK] IndexNow-Pings abgeschlossen (HTTP 200/202 = akzeptiert)."
