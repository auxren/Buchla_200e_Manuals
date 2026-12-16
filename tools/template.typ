// Pandoc template for the module manual PDFs (pandoc -t typst --template ...).
// Variables set by build_manual.py: title, firmware, date, repo_url, intro (from README.md).

#let horizontalrule = line(start: (25%,0%), end: (75%,0%), stroke: 0.5pt + luma(160))

#let accent = rgb("#b5452a")

// GitHub alerts, emitted by pdf.lua as #callout("note")[...]
#let callout-style = (
  note:      (label: "Note",      color: rgb("#2f6fb0")),
  tip:       (label: "Tip",       color: rgb("#2e8540")),
  important: (label: "Important", color: rgb("#7a4cb8")),
  warning:   (label: "Warning",   color: rgb("#b7791f")),
  caution:   (label: "Caution",   color: rgb("#c0392b")),
)
#let callout(kind, body) = {
  let s = callout-style.at(kind)
  block(
    width: 100%,
    inset: (left: 10pt, rest: 8pt),
    stroke: (left: 3pt + s.color),
    fill: s.color.lighten(92%),
    radius: (right: 3pt),
    breakable: true,
  )[
    #text(weight: "bold", fill: s.color, size: 0.9em)[#s.label] \
    #body
  ]
}

#show terms.item: it => block(breakable: false)[
  #text(weight: "bold")[#it.term]
  #block(inset: (left: 1.5em, top: -0.4em))[#it.description]
]

#set document(title: [$title$])
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(justify: true, leading: 0.62em)
#show raw: set text(font: "DejaVu Sans Mono", size: 0.85em)
#show raw.where(block: true): it => block(width: 100%, inset: 8pt, radius: 3pt, fill: luma(245), it)
#show link: set text(fill: accent.darken(10%))

// Tables: light rules, shaded header row, no figure numbering.
#set table(
  inset: (x: 6pt, y: 5pt),
  stroke: (x, y) => (top: if y <= 1 { 0.6pt } else { 0.3pt } + luma(170)),
  fill: (x, y) => if y == 0 { luma(238) },
  align: left,
)
#show table.cell.where(y: 0): set text(weight: "bold")
#show table: set par(justify: false)
#show table: set text(hyphenate: false)
#show figure.where(kind: table): set block(breakable: true)
#show figure.where(kind: table): set figure(numbering: none)
#show figure.where(kind: table): it => align(left, it.body)

// Headings: each chapter (level 1) starts a new page.
#set heading(numbering: "1.1")
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  v(1.5em)
  block(below: 1.2em)[
    #text(size: 0.75em, fill: accent, weight: "bold")[CHAPTER #counter(heading).display("1")]
    #v(-0.4em)
    #text(size: 1.7em, weight: "bold")[#it.body]
  ]
}
#show heading.where(level: 2): set text(size: 1.25em)
#show heading.where(level: 3): set text(size: 1.05em)

// ---- Cover ----
#set page(paper: "us-letter", margin: (x: 1in, y: 1in))
#page(numbering: none)[
  #v(2.2in)
  #text(size: 0.95em, fill: accent, weight: "bold", tracking: 0.08em)[BUCHLA 200e · COMMUNITY FIRMWARE]
  #v(0.3em)
  #text(size: 2.4em, weight: "bold", hyphenate: false)[$title$]
  #v(0.6em)
  #line(length: 100%, stroke: 1pt + accent)
  #v(0.4em)
  #text(size: 1.1em)[User manual$if(firmware)$ · firmware *$firmware$*$endif$]
  $if(intro)$
  #v(1.6em)
  #set text(size: 0.95em)
  $intro$
  $endif$
  #place(bottom)[
    #set text(size: 0.8em, fill: luma(90))
    $if(date)$Built $date$. $endif$Community documentation, not a Buchla publication.
    $if(repo_url)$Latest version and sources: #link("$repo_url$")[#raw("$repo_url$")]$endif$
  ]
]

// ---- Contents ----
#page(numbering: none)[
  #text(size: 1.7em, weight: "bold")[Contents]
  #v(0.8em)
  #outline(title: none, depth: 2, indent: auto)
]

// ---- Body ----
#set page(
  numbering: "1",
  header: context {
    if counter(page).get().first() > 0 [
      #set text(size: 0.8em, fill: luma(110))
      $title$ #h(1fr) $if(firmware)$Firmware $firmware$$endif$
      #v(-0.5em)
      #line(length: 100%, stroke: 0.4pt + luma(200))
    ]
  },
)
#counter(page).update(1)

$body$
