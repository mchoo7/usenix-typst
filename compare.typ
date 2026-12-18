// Show the two pages of the USENIX example at their original physical size.
#set document(title: [USENIX sample — LaTeX and Typst])
#set page(width: 17in + 36pt, height: 11in + 48pt, margin: 12pt, fill: rgb("#e9edf1"))
#set text(font: "Libertinus Serif", size: 12pt)
#for n in (1, 2) {
  if n > 1 { pagebreak() }
  grid(
    columns: (8.5in, 8.5in),
    rows: (24pt, 11in),
    column-gutter: 12pt,
    [*LaTeX*  ·  usenix.pdf #h(1fr) #n],
    [*Typst*  ·  main.pdf #h(1fr) #n],
    block(fill: white, image("usenix.pdf", page: n, width: 8.5in)),
    block(fill: white, image("main.pdf", page: n, width: 8.5in)),
  )
}
