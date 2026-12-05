// laudate.typ — Typst port of laudate.sty + the card geometry from omni.tex.
//
// Mirrors the LaTeX setup:
//   geometry   2.5in x 3.5in card, 0.25in margins
//   erewhon    Utopia-style serif (falls back to Libertinus Serif)
//   lettrine   3-line drop cap, hung fully in the margin, VioletRed4
//   verse      block centered on the width of its longest line
//   \attrib    right-aligned footnote-size attribution

#let violet-red-4 = rgb("#8B2252") // x11names VioletRed4
// Erewhon (Utopia) is a TeX-only font; Libertinus Serif ships with Typst.
// Prepend an OTF Erewhon/Heuristica here if installed (typst warns about
// every missing family in the list).
#let body-fonts = ("Libertinus Serif",)
// GoudyIn's source: Dieter Steffmann's "Goudy Initialen" TTF, loaded from
// fonts/ via `--font-path fonts`. Falls back to Libertinus Serif if absent.
#let initial-fonts = ("Goudy Initialen", "Libertinus Serif")

#let body-size = 10pt
#let leading = 0.55em // gap between lines (≈ LaTeX 12pt baselineskip at 10pt)
#let verse-indent = 1.5em // verse.sty \vin, used by `\\>`

// Card page setup. Use as `#show: card`.
#let card(body) = {
  set page(
    width: 2.5in,
    height: 3.5in,
    margin: 0.25in,
    numbering: none,
  )
  set text(font: body-fonts, size: body-size, lang: "la", hyphenate: false)
  set par(leading: leading, justify: false)
  body
}

// Full-text-area icon page (the LaTeX `figure` with a 2in-wide image).
#let icon(path) = {
  align(center + horizon, image(path, width: 2in))
  pagebreak()
}

// \poemtitle with \poemtitlefont = \large\itshape\centering
#let poem-title(title) = {
  align(center, text(size: 1.2em, style: "italic", title))
  v(1.2em)
}

// Gap between the drop cap and the text beside it.
#let lettrine-gap = 0.3em

// Pending drop-cap wrap: how many more verse lines must clear the cap, and
// how far to indent them (from the stanza's left edge).
#let lettrine-state = state("lettrine", (remaining: 0, indent: 0pt))

// Indent (e.g. \vin) already applied to the current verse line, so a drop
// cap on an indented line still aligns with the stanza's left edge.
#let line-offset = state("line-offset", 0pt)

// Drop cap (lettrine). `letter` is set flush with the stanza's left edge
// (the text below it) and spans `lines` lines; those lines are pushed right
// to clear it
// (the following verse lines are handled by `verse`). `rest` is italic
// (LettrineTextFont = \itshape).
#let lettrine(letter, rest, lines: 3) = context {
  // Typst's default text edges are cap-height/baseline, so the baseline-to-
  // baseline distance is cap-height + leading.
  let cap-h = measure(text(top-edge: "cap-height", bottom-edge: "baseline")[X]).height
  let gap = par.leading.to-absolute()
  // From the cap line of line 1 down to the baseline of line `lines`.
  let target = cap-h + (lines - 1) * (cap-h + gap)
  let probe = text(
    font: initial-fonts,
    size: 1em,
    top-edge: "cap-height",
    bottom-edge: "baseline",
    letter,
  )
  let scale = target / measure(probe).height
  let cap = text(
    font: initial-fonts,
    size: scale * 1em,
    fill: violet-red-4,
    top-edge: "cap-height",
    bottom-edge: "baseline",
    letter,
  )
  let w = measure(cap).width
  let offset = line-offset.get().to-absolute()
  // Indent from the stanza's left edge so the text clears the cap.
  let indent = w + lettrine-gap.to-absolute()
  box(place(top + left, dx: -offset, dy: -cap-h, cap))
  h(calc.max(0pt, indent - offset))
  lettrine-state.update((remaining: lines - 1, indent: indent))
  text(style: "italic", rest)
}

// Prefix for a verse line: if a drop cap above still overlaps, indent the
// line so its text starts clear of the cap.
// Beside the cap, text aligns with the text after the cap; the line's own
// indent (\vin, `base`) applies only if it reaches further than that.
#let lettrine-clear(base) = context {
  let s = lettrine-state.get()
  let base = base.to-absolute()
  if s.remaining > 0 {
    h(calc.max(s.indent, base))
    lettrine-state.update((..s, remaining: s.remaining - 1))
  } else if base > 0pt { h(base) }
}

// A verse stanza. `lines` is an array of content; a line written as
// `(indent: true, body: [...])` is indented by \vin (LaTeX `\\>`).
// `width-from` reproduces `\settowidth{\versewidth}{...}`: the stanza is a
// left-aligned block whose width is that text's, centered on the page.
#let verse(width-from: none, ..lines) = context {
  let w = if width-from == none { auto } else { measure(width-from).width }
  let rendered = lines.pos().map(l => {
    let indented = type(l) == dictionary and l.at("indent", default: false)
    let base = if indented { verse-indent } else { 0pt }
    line-offset.update(base) + lettrine-clear(base) + if indented { l.body } else { l }
  })
  align(center, block(width: w, align(left, rendered.join(linebreak()))))
  line-offset.update(0pt)
  v(0.6em)
}

// Shorthand for an indented verse line.
#let vin(body) = (indent: true, body: body)

// \attrib: \raggedleft\footnotesize
#let attrib(body) = align(right, text(size: 0.8em, body))
