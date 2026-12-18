// Typst port of the accompanying usenix.sty for 10pt, letterpaper articles.

// The first item is the name. Each remaining item is a separate italic line.
#let byline(authors) = {
  if authors.len() == 0 { return }
  set text(size: 12pt)
  set par(leading: 2.5pt, spacing: 2.5pt, first-line-indent: 0pt)

  let entries = authors.map(author => {
    let (name, ..lines) = author
    text(name)
    for item in lines {
      linebreak()
      text(style: "italic", item)
    }
  })

  // Keep each author's lines together and wrap the row only when necessary.
  layout(size => {
    let gap = 4em.to-absolute()
    let row(items) = grid(columns: (auto,) * items.len(), column-gutter: gap, ..items)
    let start = 0
    let width = 0pt
    for (i, entry) in entries.enumerate() {
      let w = measure(entry).width
      if i > start and width + w > size.width {
        row(entries.slice(start, i))
        v(6pt)
        start = i
        width = 0pt
      }
      width += w + gap
    }
    row(entries.slice(start))
  })
}

#let masthead(title, authors) = {
  set align(center)
  set par(justify: false, first-line-indent: 0pt)
  set text(hyphenate: false)
  set block(spacing: 0pt)
  set footnote(numbering: "*")
  let title-block = block(text(size: 14.35pt, weight: "bold", title))
  let names = byline(authors)

  // Account for the title line box in LaTeX’s 2em top skip.
  layout(size => {
    let title-height = measure(title-block, width: size.width).height
    let used = 8pt + title-height + measure(names, width: size.width).height
    let gap = if authors.len() == 0 {
      0pt
    } else {
      calc.max(0.075in, calc.min(2.5in - used, 0.375in))
    }
    block(width: 100%, height: calc.max(2.5in, used + gap), {
      v(1fr)
      v(8pt)
      title-block
      v(gap)
      names
      v(1fr)
    })
  })
}

// Use review for double-blind submissions, print for monochrome links,
// and page-numbers: false for a camera-ready copy.
// For a balanced last page, insert #colbreak() at the final column split.
#let usenix(
  title: [],
  authors: (),
  review: false,
  print: false,
  page-numbers: true,
  body,
) = {
  set document(title: title, author: if review { () } else { authors.map(a => a.first()) })
  set page(
    paper: "us-letter",
    margin: (x: 0.75in, y: 1in),
    columns: 2,
    numbering: if page-numbers { "1" },
    number-align: center + bottom,
    footer-descent: 22pt,
  )
  set columns(gutter: 0.33in)

  // Nimbus Roman is a Times-compatible face. Fix the line box so that
  // the baseline step is 8pt + 2pt + 2pt, even with a fallback font.
  set text(
    font: ("Nimbus Roman", "STIX Two Text", "Libertinus Serif"),
    lang: "en", size: 10pt, kerning: true,
    spacing: 106%, costs: (hyphenation: 55%),
    top-edge: 0.8em, bottom-edge: -0.2em,
  )
  set par(
    justify: true, leading: 0.2em, spacing: 0.2em, first-line-indent: 1em,
    justification-limits: (
      spacing: (min: 62%, max: 150%),
      tracking: (min: -0.005em, max: 0.005em),
    ),
  )
  show math.equation: set text(font: ("STIX Two Math", "New Computer Modern Math"))
  set raw(theme: none)
  show raw: set text(font: "Nimbus Mono PS", size: 10pt, tracking: -0.09em)
  show raw.where(block: true): set block(spacing: 10pt)
  set footnote.entry(clearance: 3pt, gap: 3pt)
  show footnote.entry: set text(size: 8pt)
  show footnote.entry: set par(leading: 1.5pt)
  set terms(hanging-indent: 2.5em, spacing: 10pt)
  show terms: set block(above: 14pt, below: 11pt)
  show bibliography: it => {
    set par(spacing: 10pt)
    show link: link => context {
      set text(font: "Nimbus Mono PS", size: 10pt, tracking: -0.09em)
      // Start long URLs on a fresh line so the extension is not stranded.
      if measure(link.body).width > (7in - 0.33in) / 2 { linebreak() }
      link
    }
    it
  }

  set heading(numbering: "1.1", supplement: [Section])
  show heading: set text(size: 10pt, weight: "bold")
  show heading.where(level: 2): set text(size: 12pt)
  show heading.where(level: 1): set text(size: 12pt)
  show heading: set block(above: 16pt, below: 9pt)
  show heading.where(level: 1): set block(above: 18pt, below: 11pt)
  // article.cls separates the section number and heading with a quad.
  show heading: it => {
    if it.numbering == none {
      it
    } else {
      block(sticky: true, {
        counter(heading).display(it.numbering)
        h(1em)
        it.body
      })
    }
  }
  let abstract = heading.where(level: 1, body: [Abstract])
  show abstract: set heading(numbering: none)
  show abstract: set align(center)
  show abstract: set block(above: 0pt, below: 3pt)
  show heading.where(level: 1, body: [Acknowledgments]): set heading(numbering: none)
  show heading.where(level: 1, body: [Availability]): set heading(numbering: none)

  set figure(placement: auto, gap: 24pt)
  show figure.caption: set align(left)
  show figure.caption: it => pad(bottom: 15pt, it)
  show figure.caption: set text(size: 10pt)
  // Like the example's BibTeX plain style, use alphabetical entries and
  // sorted numeric citations. The built-in ACM style also emits linked URLs.
  set bibliography(style: "association-for-computing-machinery", title: [References])
  show link: set text(fill: rgb("#0000b2")) if not print
  show footnote: set text(fill: rgb("#00cc00")) if not print
  show ref: set text(fill: rgb("#00cc00")) if not print
  show cite: set text(fill: rgb("#b20000")) if not print

  show <anon>: if review { hide } else { it => it }
  place(top + center, scope: "parent", float: true, clearance: 0pt, {
    masthead(title, if review { () } else { authors })
  })

  // Page-wide floats don't emit footnote entries in the column. Place
  // the title notes explicitly, then restart Arabic numbering for the text.
  context {
    let notes = query(selector(footnote).before(here()))
    if notes.len() > 0 {
      place(bottom + left, float: true, {
        line(length: 30%, stroke: 0.4pt)
        for note in notes { footnote.entry(note) }
      })
    }
  }
  counter(footnote).update(0)
  body
}
