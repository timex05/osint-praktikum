#!/usr/bin/env python3
# /// script
# requires-python = ">=3.10"
# dependencies = [
#   "pymupdf>=1.24.0",
# ]
# ///
"""Inject interactive AcroForm text fields into a Typst-compiled PDF.

Reads field coordinates emitted by `typst query ... "<pdf-field>" --field value`
from stdin and overlays matching AcroForm text widgets onto the target PDF.
"""

import json
import os
import sys
import pymupdf


def main() -> int:
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <pdf_path> < fields.json", file=sys.stderr)
        return 2

    pdf_path = sys.argv[1]
    fields = json.load(sys.stdin)
    if not fields:
        return 0

    doc = pymupdf.open(pdf_path)
    seen_names: set[str] = set()

    for idx, field in enumerate(fields):
        name = str(field["name"])
        if name in seen_names:
            name = f"{name}_{idx}"
        seen_names.add(name)

        page_idx = int(field["page"]) - 1
        x = float(field["x"])
        y = float(field["y"])
        w = float(field["w"])
        h = float(field["h"])
        multiline = bool(field.get("multiline", False))

        page = doc[page_idx]
        widget = pymupdf.Widget()
        widget.field_name = name
        widget.field_type = pymupdf.PDF_WIDGET_TYPE_TEXT
        widget.rect = pymupdf.Rect(x, y, x + w, y + h)
        widget.text_font = "Helv"
        widget.text_fontsize = 9.0 if multiline else 9.5
        widget.text_color = (0.059, 0.090, 0.165)
        widget.fill_color = (0.973, 0.980, 0.988)
        widget.border_color = (0.796, 0.835, 0.882)
        widget.border_width = 0.5
        if multiline:
            widget.field_flags |= pymupdf.PDF_TX_FIELD_IS_MULTILINE
        page.add_widget(widget)

    tmp_path = f"{pdf_path}.tmp"
    doc.save(tmp_path, garbage=3, deflate=True)
    doc.close()
    os.replace(tmp_path, pdf_path)
    print(f"[OK] {len(fields)} PDF-Formularfelder injiziert -> {pdf_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
