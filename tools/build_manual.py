#!/usr/bin/env python3
"""Build one PDF per module manual from docs/<module>/README.md + NN-*.md.

    python3 tools/build_manual.py              # every module
    python3 tools/build_manual.py 251e 259e    # just these
    python3 tools/build_manual.py --out site/pdf

Needs pandoc (3.1.12 or newer) on PATH and the Python package `typst`
(pip install -r tools/requirements.txt). Output: <out>/<module>-manual.pdf
"""
from __future__ import annotations

import argparse
import datetime as dt
import re
import subprocess
import sys
from pathlib import Path

import typst

HERE = Path(__file__).resolve().parent
REPO = HERE.parent
MANUAL = REPO / "docs"
REPO_URL = "https://github.com/auxren/Buchla_200e_Manuals"
MODULE_RE = re.compile(r"^\d{3}[a-z]$")          # 251e, 225s, ...
CHAPTER_RE = re.compile(r"^\d{2}-[\w-]+\.md$")    # 01-overview.md
FIRMWARE_RE = re.compile(r"Applies to firmware \*\*([^*]+)\*\*")


def modules() -> list[str]:
    return sorted(p.name for p in MANUAL.iterdir()
                  if p.is_dir() and MODULE_RE.match(p.name) and (p / "README.md").exists())


def combined_markdown(module_dir: Path) -> tuple[str, str | None]:
    files = [module_dir / "README.md"] + sorted(
        p for p in module_dir.iterdir() if CHAPTER_RE.match(p.name))
    parts = []
    for f in files:
        parts.append(f"<!-- manual-file: {f.name} -->\n\n{f.read_text(encoding='utf-8')}\n")
    readme = files[0].read_text(encoding="utf-8")
    m = FIRMWARE_RE.search(readme)
    return "\n".join(parts), (m.group(1) if m else None)


def build(module: str, out_dir: Path) -> Path:
    module_dir = MANUAL / module
    source, firmware = combined_markdown(module_dir)
    work = REPO / "build" / "manual-typ"   # Typst needs its input inside the repo (its root)
    work.mkdir(parents=True, exist_ok=True)
    typ_path = work / f"{module}-manual.typ"
    pdf_path = out_dir / f"{module}-manual.pdf"
    cmd = [
        "pandoc", "-f", "gfm+alerts", "-t", "typst",
        "--template", str(HERE / "template.typ"),
        "--lua-filter", str(HERE / "pdf.lua"),
        "-M", f"module_dir=docs/{module}",
        "-M", f"repo_blob={REPO_URL}/blob/main/",
        "-V", f"repo_url={REPO_URL}",   # -V: inserted verbatim, not escaped as markup
        "-M", f"date={dt.date.today().isoformat()}",
        "-o", str(typ_path),
    ]
    if firmware:
        cmd += ["-M", f"firmware={firmware}"]
    subprocess.run(cmd, input=source, text=True, check=True)
    # Pandoc centres every table; manuals read better with tables against the left margin.
    typ = typ_path.read_text(encoding="utf-8")
    typ = typ.replace("align(center)[#table(", "align(left)[#table(")
    typ_path.write_text(typ, encoding="utf-8")
    typst.compile(str(typ_path), output=str(pdf_path), root=str(REPO))
    return pdf_path


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("modules", nargs="*", help="module folders under docs/ (default: all)")
    ap.add_argument("--out", default=str(REPO / "build" / "manual-pdf"),
                    help="output folder (default: build/manual-pdf)")
    ap.add_argument("--keep-typ", action="store_true", help="keep the intermediate .typ files")
    args = ap.parse_args()

    out_dir = Path(args.out).resolve()
    out_dir.mkdir(parents=True, exist_ok=True)
    wanted = args.modules or modules()
    if not wanted:
        print("no module manuals found under docs/", file=sys.stderr)
        return 1
    for module in wanted:
        if not (MANUAL / module / "README.md").exists():
            print(f"{module}: docs/{module}/README.md not found", file=sys.stderr)
            return 1
        pdf = build(module, out_dir)
        if not args.keep_typ:
            (REPO / "build" / "manual-typ" / f"{module}-manual.typ").unlink()
        print(f"{module}: {pdf.relative_to(REPO) if pdf.is_relative_to(REPO) else pdf}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
