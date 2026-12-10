#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TYPST_BIN="$(find "$HOME/.local/share/mise/installs/typst" -type f -name typst 2>/dev/null | sort | tail -n 1)"
if [ -z "$TYPST_BIN" ]; then
  TYPST_BIN="$(command -v typst)"
fi

for name in Aufgabenblatt Cheat_Sheet Loesungshinweise Musterloesung; do
  if [ -f "$ROOT/docs/$name.typ" ]; then
    "$TYPST_BIN" compile --root "$ROOT" "$ROOT/docs/$name.typ" "$ROOT/docs/$name.pdf"
    FIELDS_JSON="$("$TYPST_BIN" eval --root "$ROOT" 'query(<pdf-field>).map(it => it.value)' --in "$ROOT/docs/$name.typ")"
    if [ "$FIELDS_JSON" != "[]" ]; then
      printf '%s' "$FIELDS_JSON" | uv run --script "$ROOT/scripts/add-pdf-fields.py" "$ROOT/docs/$name.pdf"
    fi
    echo "[OK] docs/$name.pdf"
  fi
done
