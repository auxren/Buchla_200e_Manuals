# Writing guide for the module manuals

The manuals are plain Markdown. The same files are read three ways: on GitHub, on the website (Zensical,
configured in `zensical.toml` and published by `.github/workflows/manual.yml`) and as one PDF per module (Pandoc + Typst,
`tools/build_manual.py`). Write for GitHub and the other two follow.

## Starting a module

1. Copy `docs/_template/` to `docs/<module>/` (the folder name is the module number, e.g. `259e`).
2. Fill in `README.md`: the H1 is the module's full name (it becomes the PDF title), keep the line
   `Applies to firmware **30.xCy**.` (the PDF cover and page headers read it), and keep the numbered contents list.
3. Add a row to the tables in `docs/README.md` and the repository `README.md`.
4. When the module gets a new community build, update the manual and its `Applies to firmware` line.
   `tools/check_firmware_current.py` (run by every build and weekly) warns when a manual is behind.

## Files and order

- Chapters are `NN-short-name.md`; the number sets the order on the website and in the PDF.
  Renumber when you insert a chapter, and fix the links.
- Each chapter starts with exactly one `# Heading`; use `##` and `###` below it.
- Images go in `docs/<module>/img/`, SVG preferred, linked relatively: `![Front panel](img/panel.svg)`.

## Links

- Between chapters: `[Tempo](04-tempo-and-sync.md#master-clock)`. These become in-document links in the PDF.
- To anything outside `docs/` (release notes, INSTALL.md, the repository README): the full GitHub URL, e.g.
  `https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/251e/30.7C6/INSTALL.md`.
  The website only contains the manual pages, so a relative link out of `docs/` would break there.

## Notes, warnings and unverified behaviour

Use GitHub alerts only (they render on GitHub, the website and the PDF):

```
> [!NOTE]         background or a difference from Buchla's own firmware or guide
> [!TIP]          a useful technique
> [!WARNING]      something that can lose presets, calibration or a working module
> [!IMPORTANT]
> **Needs verification:** what to check on a real module.
```

Mark features from community builds with *New in 30.7C3.* (italic, its own line or end of sentence).

## Accuracy

Every statement about what a control does must come from the firmware (the release notes, firmware analysis,
or a test on a module) or from Buchla's documentation checked against the firmware. When unsure,
write what is known and add a **Needs verification** alert. Do not copy Buchla's text or images; write in your own words.

This repository is public. Never name, link to or quote private material (private repositories, their file
names or paths, unreleased builds or patches); describe what the firmware does, not where the evidence lives.

## Building locally

```
python3 -m venv .venv && .venv/bin/pip install -r tools/requirements.txt
.venv/bin/zensical serve                               # website at http://localhost:8000
.venv/bin/python tools/build_manual.py 251e     # build/manual-pdf/251e-manual.pdf
```

Pandoc 3.1.12 or newer must be on PATH (`brew install pandoc`).
