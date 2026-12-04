#!/usr/bin/env python3
"""Render Markdown workshop docs to print-ready PDFs via headless Chromium."""
import html
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

CSS = """
@page { size: A4; margin: 18mm 16mm; }
body { font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif; color: #111827; font-size: 10.5pt; line-height: 1.5; }
h1 { font-size: 18pt; border-bottom: 2px solid #0f172a; padding-bottom: 6px; margin-top: 0; }
h2 { font-size: 13pt; color: #0f172a; margin-top: 18px; border-bottom: 1px solid #cbd5e1; padding-bottom: 3px; page-break-after: avoid; }
h3 { font-size: 11pt; color: #1e3a8a; margin-top: 14px; page-break-after: avoid; }
p { margin: 6px 0 8px; }
ul, ol { margin: 4px 0 10px 20px; padding: 0; }
li { margin: 3px 0; }
code { font-family: ui-monospace, SFMono-Regular, Menlo, monospace; background: #f1f5f9; padding: 1px 4px; border-radius: 3px; font-size: 9.2pt; }
pre { background: #f8fafc; border: 1px solid #cbd5e1; border-radius: 6px; padding: 10px 12px; overflow-x: auto; font-size: 8.8pt; page-break-inside: avoid; }
pre code { background: transparent; padding: 0; }
blockquote { border-left: 4px solid #dc2626; background: #fef2f2; margin: 10px 0; padding: 8px 12px; font-size: 9.8pt; }
table { width: 100%; border-collapse: collapse; margin: 10px 0 14px; font-size: 9pt; page-break-inside: auto; }
tr { page-break-inside: avoid; }
th, td { border: 1px solid #94a3b8; padding: 6px 8px; text-align: left; vertical-align: top; }
th { background: #f1f5f9; font-weight: 600; }
img { max-width: 100%; border: 1px solid #cbd5e1; border-radius: 6px; margin: 8px 0; page-break-inside: avoid; }
hr { border: none; border-top: 1px solid #cbd5e1; margin: 14px 0; }
"""


def inline_md(text: str, base_dir: Path) -> str:
    # Escape HTML first (preserve &nbsp; for empty fillable table cells)
    t = html.escape(text).replace("&amp;nbsp;", "&nbsp;")
    # Images ![alt](path)
    def img_repl(m):
        alt, src = m.group(1), m.group(2)
        p = (base_dir / src).resolve()
        uri = p.as_uri() if p.exists() else src
        return f'<img src="{uri}" alt="{alt}">'
    t = re.sub(r'!\[([^\]]*)\]\(([^)]+)\)', img_repl, t)
    # Inline code
    t = re.sub(r'`([^`]+)`', r'<code>\1</code>', t)
    # Bold & italic
    t = re.sub(r'\*\*([^*]+)\*\*', r'<strong>\1</strong>', t)
    t = re.sub(r'\*([^*]+)\*', r'<em>\1</em>', t)
    return t


def md_to_html(md_text: str, base_dir: Path) -> str:
    lines = md_text.splitlines()
    out = []
    in_code = False
    in_ul = False
    in_ol = False
    in_table = False

    def close_lists():
        nonlocal in_ul, in_ol
        if in_ul:
            out.append("</ul>")
            in_ul = False
        if in_ol:
            out.append("</ol>")
            in_ol = False

    def close_table():
        nonlocal in_table
        if in_table:
            out.append("</tbody></table>")
            in_table = False

    i = 0
    while i < len(lines):
        line = lines[i]
        if line.strip().startswith("```"):
            close_lists()
            close_table()
            if not in_code:
                in_code = True
                out.append("<pre><code>")
            else:
                in_code = False
                out.append("</code></pre>")
            i += 1
            continue
        if in_code:
            out.append(html.escape(line))
            i += 1
            continue

        stripped = line.strip()
        if not stripped:
            close_lists()
            close_table()
            i += 1
            continue

        if stripped == "---":
            close_lists()
            close_table()
            out.append("<hr>")
            i += 1
            continue

        # Tables
        if stripped.startswith("|") and stripped.endswith("|"):
            close_lists()
            cells = [c.strip() for c in stripped.strip("|").split("|")]
            if not in_table:
                # Check if next line is separator
                if i + 1 < len(lines) and set(lines[i + 1].replace("|", "").replace("-", "").replace(":", "").strip()) == set():
                    in_table = True
                    out.append("<table><thead><tr>" + "".join(f"<th>{inline_md(c, base_dir)}</th>" for c in cells) + "</tr></thead><tbody>")
                    i += 2
                    continue
            else:
                out.append("<tr>" + "".join(f"<td>{inline_md(c, base_dir)}</td>" for c in cells) + "</tr>")
                i += 1
                continue

        close_table()

        if stripped.startswith("> "):
            close_lists()
            out.append(f"<blockquote>{inline_md(stripped[2:], base_dir)}</blockquote>")
        elif stripped.startswith("### "):
            close_lists()
            out.append(f"<h3>{inline_md(stripped[4:], base_dir)}</h3>")
        elif stripped.startswith("## "):
            close_lists()
            out.append(f"<h2>{inline_md(stripped[3:], base_dir)}</h2>")
        elif stripped.startswith("# "):
            close_lists()
            out.append(f"<h1>{inline_md(stripped[2:], base_dir)}</h1>")
        elif stripped.startswith("- "):
            if in_ol:
                out.append("</ol>")
                in_ol = False
            if not in_ul:
                out.append("<ul>")
                in_ul = True
            out.append(f"<li>{inline_md(stripped[2:], base_dir)}</li>")
        elif re.match(r'^\d+\.\s+', stripped):
            if in_ul:
                out.append("</ul>")
                in_ul = False
            if not in_ol:
                out.append("<ol>")
                in_ol = True
            item = re.sub(r'^\d+\.\s+', '', stripped)
            out.append(f"<li>{inline_md(item, base_dir)}</li>")
        else:
            close_lists()
            out.append(f"<p>{inline_md(stripped, base_dir)}</p>")
        i += 1

    close_lists()
    close_table()
    return f"<!doctype html><html lang='de'><head><meta charset='utf-8'><style>{CSS}</style></head><body>" + "\n".join(out) + "</body></html>"


TARGETS = [
    (ROOT / "docs" / "Aufgabenblatt.md", ROOT / "docs" / "Aufgabenblatt.pdf"),
    (ROOT / "docs" / "Cheat_Sheet.md", ROOT / "docs" / "Cheat_Sheet.pdf"),
    (ROOT / "organizer-private" / "Musterloesung.md", ROOT / "organizer-private" / "Musterloesung.pdf"),
]

with tempfile.TemporaryDirectory() as tmp:
    tmp_path = Path(tmp)
    for md_path, pdf_path in TARGETS:
        html_doc = md_to_html(md_path.read_text(encoding="utf-8"), md_path.parent)
        html_file = tmp_path / f"{md_path.stem}.html"
        html_file.write_text(html_doc, encoding="utf-8")
        subprocess.run([
            "chromium", "--headless=new", "--disable-gpu", "--no-sandbox",
            "--no-pdf-header-footer", f"--print-to-pdf={pdf_path}",
            html_file.as_uri()
        ], check=True)
        print(f"[OK] Rendered {pdf_path}")
