#!/usr/bin/env python3
"""Warn when a manual describes older firmware than the newest community build.

Reads each docs/<module>/README.md line "Applies to firmware **30.7C6**." and compares it with
the newest community build listed for that module in the signed release catalog of
Buchla_Community_FW_Releases (catalog.json). Unlisted experimental builds are not in the
catalog, so they never trigger a warning.

    python3 tools/check_firmware_current.py                     # fetch the catalog from GitHub
    python3 tools/check_firmware_current.py --catalog path/to/catalog.json
    python3 tools/check_firmware_current.py --strict            # exit 1 when a manual is behind

In GitHub Actions the warnings appear as annotations on the run and on the README files.
"""
from __future__ import annotations

import argparse
import json
import os
import re
import sys
import urllib.request
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
DOCS = REPO / "docs"
CATALOG_URL = ("https://raw.githubusercontent.com/auxren/Buchla_Community_FW_Releases/"
               "main/catalog.json")
MODULE_RE = re.compile(r"^\d{3}[a-z]$")
FIRMWARE_RE = re.compile(r"Applies to firmware \*\*([^*]+)\*\*")


def version_key(version: str) -> tuple[int, ...]:
    """30.7C6 -> (30, 7, 6); 30.5AC3 -> (30, 5, 3); 30.7C6.1 -> (30, 7, 6, 1)."""
    return tuple(int(n) for n in re.findall(r"\d+", version))


def load_catalog(source: str | None) -> dict:
    if source:
        return json.loads(Path(source).read_text(encoding="utf-8"))
    with urllib.request.urlopen(CATALOG_URL, timeout=30) as resp:
        return json.load(resp)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--catalog", help="local catalog.json instead of fetching it")
    ap.add_argument("--strict", action="store_true", help="exit 1 if any manual is behind")
    args = ap.parse_args()

    newest = {}
    for module in load_catalog(args.catalog)["modules"]:
        ids = [b["id"] for b in module.get("community", []) if b.get("id")]
        if ids:
            newest[module["model"]] = max(ids, key=version_key)

    in_actions = os.environ.get("GITHUB_ACTIONS") == "true"
    behind = 0
    written = set()
    for readme in sorted(DOCS.glob("*/README.md")):
        module = readme.parent.name
        if not MODULE_RE.match(module):
            continue
        written.add(module)
        m = FIRMWARE_RE.search(readme.read_text(encoding="utf-8"))
        rel = readme.relative_to(REPO)
        if not m:
            print(f"{module}: no 'Applies to firmware **...**' line in {rel}")
            continue
        documented = m.group(1).strip()
        latest = newest.get(module)
        if latest is None:
            print(f"{module}: manual covers {documented}; no community build in the catalog")
        elif version_key(documented) >= version_key(latest):
            print(f"{module}: up to date ({documented})")
        else:
            behind += 1
            msg = f"{module} manual covers {documented}, but the newest community build is {latest}"
            print(f"::warning file={rel},title=Manual behind firmware::{msg}" if in_actions
                  else f"{module}: BEHIND - {msg}")

    missing = sorted(set(newest) - written)
    if missing:
        print(f"No manual yet for {len(missing)} module(s) with community builds: {', '.join(missing)}")
    return 1 if (behind and args.strict) else 0


if __name__ == "__main__":
    sys.exit(main())
