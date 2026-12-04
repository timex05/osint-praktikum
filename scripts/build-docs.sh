#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TYPST_BIN="$(find "$HOME/.local/share/mise/installs/typst" -type f -name typst 2>/dev/null | sort | tail -n 1)"
if [ -z "$TYPST_BIN" ]; then
  TYPST_BIN="$(command -v typst)"
fi

for name in Aufgabenblatt Cheat_Sheet Musterloesung; do
  if [ -f "$ROOT/docs/$name.typ" ]; then
    "$TYPST_BIN" compile --root "$ROOT" "$ROOT/docs/$name.typ" "$ROOT/docs/$name.pdf"
    echo "[OK] docs/$name.pdf"
  fi
done
