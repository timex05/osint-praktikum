#!/usr/bin/env python3
"""Convert Markdown workshop docs to Typst (.typ) and compile to PDF via Typst."""
import os
import re
import shutil
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def find_typst() -> list[str]:
    direct = shutil.which("typst")
    mise_bin = Path.home() / ".local/share/mise/installs/typst"
    if mise_bin.exists():
        bins = sorted(mise_bin.glob("*/typst*/typst")) + sorted(mise_bin.glob("*/typst"))
        if bins:
            return [str(bins[-1])]
    if direct:
        return ["mise", "x", "typst@0.15.1", "--", "typst"]
    raise RuntimeError("typst not found")


def esc_typst(text: str) -> str:
    # Escape Typst special characters in plain text
    for ch in ("\\", "#", "$", "@", "<", ">", "*", "_", "[", "]", "`", "~"):
        text = text.replace(ch, "\\" + ch)
    return text


def inline_typst(text: str, base_dir: Path) -> str:
    """Convert inline markdown (images, code, bold, italic) to Typst markup."""
    if text.strip() in ("&nbsp;", ""):
        return "#v(8pt)"

    if re.fullmatch(r"`_{10,}`", text.strip()):
        return "#answer_line()"

    # 1. Stash inline code spans as placeholders so **...** and *...* can wrap them cleanly
    code_stash: list[str] = []

    def stash_code(m):
        inner = m.group(1)
        idx = len(code_stash)
        if re.fullmatch(r"_{10,}", inner):
            code_stash.append('#box(width: 1fr, line(length: 100%, stroke: 0.6pt + rgb("#64748b")))')
        else:
            escaped = inner.replace("\\", "\\\\").replace('"', '\\"')
            code_stash.append(f'#raw("{escaped}")')
        return f"\x00CODE{idx}\x00"

    work = re.sub(r"`([^`]+)`", stash_code, text)

    # 2. Stash images
    def stash_img(m):
        src = m.group(2)
        abs_p = (base_dir / Path(src)).resolve()
        rel_from_root = "/" + str(abs_p.relative_to(ROOT))
        idx = len(code_stash)
        code_stash.append(f'\n#align(center, block(stroke: 0.6pt + rgb("#cbd5e1"), radius: 6pt, clip: true, image("{rel_from_root}", width: 52%)))\n')
        return f"\x00CODE{idx}\x00"

    work = re.sub(r"!\[([^\]]*)\]\(([^)]+)\)", stash_img, work)

    def restore(s: str) -> str:
        return re.sub(r"\x00CODE(\d+)\x00", lambda m: code_stash[int(m.group(1))], s)

    # 3. Bold **...** and italic *...*
    tokens = re.split(r"(\*\*[^*]+\*\*|\*[^*]+\*)", work)
    out = []
    for tok in tokens:
        if tok.startswith("**") and tok.endswith("**") and len(tok) > 4:
            out.append(f"#strong[{restore(esc_typst(tok[2:-2]))}]")
        elif tok.startswith("*") and tok.endswith("*") and len(tok) > 2:
            out.append(f"#emph[{restore(esc_typst(tok[1:-1]))}]")
        else:
            out.append(restore(esc_typst(tok).replace("&nbsp;", " ")))
    return "".join(out)


def md_to_typst(md_text: str, base_dir: Path, doc_title: str) -> str:
    lines = md_text.splitlines()
    out = [
        '#import "/docs/template.typ": osint_doc, answer_line, callout',
        f'#show: osint_doc.with(title: "{doc_title}")',
        "",
    ]
    in_code = False
    code_lang = ""
    code_buf: list[str] = []
    i = 0

    while i < len(lines):
        line = lines[i]
        stripped = line.strip()

        # Fenced code block
        if stripped.startswith("```"):
            if not in_code:
                in_code = True
                code_lang = stripped[3:].strip()
                code_buf = []
            else:
                in_code = False
                out.append(f"```{code_lang}")
                out.extend(code_buf)
                out.append("```")
                out.append("")
            i += 1
            continue
        if in_code:
            code_buf.append(line)
            i += 1
            continue

        if not stripped:
            out.append("")
            i += 1
            continue

        if stripped == "---":
            out.append('#v(4pt)\n#line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))\n#v(4pt)')
            i += 1
            continue

        # Blockquote (group consecutive > lines)
        if stripped.startswith("> "):
            bq_lines = []
            while i < len(lines) and lines[i].strip().startswith("> "):
                bq_lines.append(inline_typst(lines[i].strip()[2:], base_dir))
                i += 1
            out.append("#callout[\n  " + " \\\n  ".join(bq_lines) + "\n]")
            continue

        # Tables
        if stripped.startswith("|") and stripped.endswith("|") and i + 1 < len(lines):
            next_s = lines[i + 1].strip()
            if next_s.startswith("|") and set(next_s.replace("|", "").replace("-", "").replace(":", "").strip()) == set():
                headers = [c.strip() for c in stripped.strip("|").split("|")]
                ncols = len(headers)
                rows = []
                i += 2
                while i < len(lines) and lines[i].strip().startswith("|") and lines[i].strip().endswith("|"):
                    cells = [c.strip() for c in lines[i].strip().strip("|").split("|")]
                    while len(cells) < ncols:
                        cells.append("")
                    rows.append(cells[:ncols])
                    i += 1

                col_spec = ", ".join(["1fr"] * ncols)
                out.append(f"#table(\n  columns: ({col_spec}),")
                out.append("  table.header(" + ", ".join(f"[#strong[{inline_typst(h, base_dir)}]]" for h in headers) + "),")
                for r in rows:
                    row_cells = []
                    for c in r:
                        if c in ("", "&nbsp;"):
                            row_cells.append("[#v(10pt)]")
                        else:
                            row_cells.append(f"[{inline_typst(c, base_dir)}]")
                    out.append("  " + ", ".join(row_cells) + ",")
                out.append(")")
                out.append("")
                continue

        # Headings
        if stripped.startswith("### "):
            out.append(f"=== {inline_typst(stripped[4:], base_dir)}")
            i += 1
            continue
        if stripped.startswith("## "):
            out.append(f"== {inline_typst(stripped[3:], base_dir)}")
            i += 1
            continue
        if stripped.startswith("# "):
            out.append(f"= {inline_typst(stripped[2:], base_dir)}")
            i += 1
            continue

        # Standalone answer line
        if re.fullmatch(r"`_{10,}`", stripped):
            out.append("#answer_line()")
            i += 1
            continue

        # Bullet list
        if stripped.startswith("- "):
            out.append(f"- {inline_typst(stripped[2:], base_dir)}")
            i += 1
            continue

        # Numbered list
        m_ol = re.match(r"^(\d+)\.\s+(.*)$", stripped)
        if m_ol:
            num, rest = m_ol.group(1), m_ol.group(2)
            out.append(f"#strong[{num}.] {inline_typst(rest, base_dir)}")
            i += 1
            continue

        # Normal paragraph / labeled answer line
        out.append(inline_typst(stripped, base_dir) + " \\")
        i += 1

    return "\n".join(out) + "\n"


TARGETS = [
    (ROOT / "docs" / "Aufgabenblatt.md", ROOT / "docs" / "Aufgabenblatt.typ", ROOT / "docs" / "Aufgabenblatt.pdf", "Aufgabenblatt"),
    (ROOT / "docs" / "Cheat_Sheet.md", ROOT / "docs" / "Cheat_Sheet.typ", ROOT / "docs" / "Cheat_Sheet.pdf", "Cheat Sheet"),
    (ROOT / "docs" / "Musterloesung.md", ROOT / "docs" / "Musterloesung.typ", ROOT / "docs" / "Musterloesung.pdf", "Musterlösung"),
    (ROOT / "organizer-private" / "Musterloesung.md", ROOT / "organizer-private" / "Musterloesung.typ", ROOT / "organizer-private" / "Musterloesung.pdf", "Musterlösung"),
]

typst_cmd = find_typst()
for md_path, typ_path, pdf_path, title in TARGETS:
    if not md_path.exists():
        continue
    typ_src = md_to_typst(md_path.read_text(encoding="utf-8"), md_path.parent, title)
    typ_path.write_text(typ_src, encoding="utf-8")
    subprocess.run(
        typst_cmd + ["compile", "--root", str(ROOT), str(typ_path), str(pdf_path)],
        check=True,
    )
    print(f"[OK] Typst compiled {pdf_path}")
