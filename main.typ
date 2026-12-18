#import "usenix.typ": usenix

#show: usenix.with(
  title: [Formatting Submissions for a USENIX Conference:\
    An (Incomplete) Example],
  authors: (
    ("Your N. Here", "Your Institution"),
    ("Second Name", "Second Institution"),
  ),
)

= Abstract

Your abstract text goes here. Just a few facts. Whet our appetites.
Not more than 200 words, if possible, and preferably closer to 150.

= Introduction

A paragraph of text goes here. Lots of text. Plenty of interesting
text. Text text text text text text text text text text text text text
text text text text text text text text text text text text text text
text text text text text text text text text text text text text text
text text text text text text text.
More fascinating text. Features galore, plethora of promises.

= Footnotes, Verbatim, and Citations

Footnotes should be places after punctuation characters, without any
spaces between said characters and footnotes, like so.#footnote[
  Remember that USENIX format stopped using endnotes and is
  now using regular footnotes.] And some embedded literal code may
look as follows.

```
int main(int argc, char *argv[])
{
    return 0;
}
```

#h(1em)Now we're going to cite somebody. Watch for the cite tag. Here it
comes. Arpaci-Dusseau and Arpaci-Dusseau #text(hyphenate: false)[co-authored] an excellent OS
book, which is also really funny~@arpaciDusseau18:osbook, and
Waldspurger got into the SIGOPS hall-of-fame due to his seminal paper
about resource management in the ESX hypervisor~@waldspurger02.

The tilde character (˜) in the tex source means a #text(hyphenate: false)[non-breaking]
space. This way, your reference will always be attached to the word
that preceded it, instead of going to the next line.

And the ’cite’ package sorts your citations by their numerical order
of the corresponding references at the end of the paper, ridding you
from the need to notice that, e.g, “Waldspurger” appears after
“Arpaci-Dusseau” when sorting references
alphabetically~@waldspurger02 @arpaciDusseau18:osbook.

It'd be nice and thoughtful of you to include a suitable link in each
and every bibtex entry that you use in your submission, to allow
reviewers (and other readers) to easily get to the cited work, as is
done in all entries found in the References section of this document.

Now we're going take a look at Section~#ref(<sec:figs>, supplement: none), but not before
observing that refs to sections and citations and such are colored and
clickable in the PDF because of the packages we've included.

= Floating Figures and Lists <sec:figs>

// The TikZ drawing uses a 1 cm grid with the origin at its center.
#let vectors = box(width: 4.45cm, height: 4.45cm, {
  let segment(a, b, stroke: 0.4pt) = place(top + left, line(start: a, end: b, stroke: stroke))
  for i in range(5) {
    let x = i * 1cm
    segment((x, 0.45cm), (x, 4.45cm), stroke: 0.4pt + luma(80%))
    segment((0cm, x + 0.45cm), (4cm, x + 0.45cm), stroke: 0.4pt + luma(80%))
  }

  segment((0cm, 2.45cm), (4cm, 2.45cm))
  segment((2cm, 0.45cm), (2cm, 4.45cm))
  for sign in (-1, 1) {
    let x = 2cm + sign * 2cm
    let y = 2.45cm - sign * 2cm
    for side in (-1, 1) {
      segment((x, 2.45cm), (x - sign * 3pt, 2.45cm + side * 1.5pt))
      segment((2cm, y), (2cm + side * 1.5pt, y + sign * 3pt))
    }

    let color = if sign == 1 { rgb("#0000ff") } else { rgb("#ff0000") }
    let tip = (2cm + sign * 1cm, 2.45cm - sign * 1cm)
    let back = sign * 5pt
    segment((2cm, 2.45cm), (tip.first() - back, tip.last() + back), stroke: 2pt + color)
    place(top + left, dx: tip.first(), dy: tip.last(), polygon(
      fill: color, (0pt, 0pt), (-2 * back, back), (-back, back), (-back, 2 * back),
    ))
  }
  place(top + left, dx: 4cm + 3pt, dy: 2.45cm - 5pt, $x$)
  place(top + left, dx: 2cm - 2pt, $y$)
  place(top + left, dx: 3cm + 3pt, dy: 1.45cm - 12pt, text(fill: rgb("#0000ff"), $u$))
  place(top + left, dx: 1cm - 17pt, dy: 3.45cm + 3pt, text(fill: rgb("#ff0000"), $-u$))
})

#figure(
  vectors,
  kind: image,
  placement: top,
  caption: [
    Text size inside figure should be as big as caption's text.
    Text size inside figure should be as big as caption's text.
    Text size inside figure should be as big as caption's text.
    Text size inside figure should be as big as caption's text.
    Text size inside figure should be as big as caption's text.
  ],
) <fig:vectors>

Here's a typical reference to a floating figure:
Figure~#ref(<fig:vectors>, supplement: none). Floats should usually be placed where latex
wants then. Figure#ref(<fig:vectors>, supplement: none) is centered, and has a caption
that instructs you to make sure that the size of the text within the
figures that you use is as big as (or bigger than) the size of the
text in the caption of the figures. Please do. Really.

In our case, we've explicitly drawn the figure inlined in latex, to
allow this tex file to cleanly compile. But usually, your figures will
reside in some file.pdf, and you'd include them in your document
with, say, \u{5c}includegraphics.

Lists are sometimes quite handy. If you want to itemize things, feel
free:

/ fread: a function that reads from a `stream` into the
  array `ptr` at most `nobj` objects of size
  `size`, returning returns the number of objects read.

/ Fred: a person's name, e.g., there once was a dude named Fred
  who separated usenix.sty from this file to allow for easy
  inclusion.

The noindent at the start of this paragraph in its tex version makes
it clear that it's a continuation of the preceding paragraph, as
opposed to a new paragraph in its own right.

== LaTeX-ing Your TeX File

People often use `pdflatex` these days for creating pdf-s from
tex files via the shell. And `bibtex`, of course. Works for us.

= Acknowledgments

The USENIX latex style is old and very tired, which is why
there's no \u{5c}acks command for you to use when
acknowledging. Sorry.

= Availability

USENIX program committees give extra points to submissions that are
backed by artifacts that are publicly available. If you made your code
or data available, it's worth mentioning this fact in a dedicated
section.

#let entries = ```bibtex
@Book{arpaciDusseau18:osbook,
  author =       {Arpaci-Dusseau, Remzi H. and Arpaci-Dusseau Andrea C.},
  title =        {Operating Systems: Three Easy Pieces},
  publisher =    {Arpaci-Dusseau Books, LLC},
  year =         2015,
  edition =      {1.00},
  url = {http://pages.cs.wisc.edu/~remzi/OSTEP/}
}
@InProceedings{waldspurger02,
  author =       {Waldspurger, Carl A.},
  title =        {Memory resource management in {VMware ESX} server},
  booktitle =    {USENIX Symposium on Operating System Design and
                  Implementation (OSDI)},
  year =         2002,
  pages =        {181--194},
  url = {https://www.usenix.org/legacy/event/osdi02/tech/waldspurger/waldspurger.pdf}}
```
#bibliography(bytes(entries.text), style: "plain.csl")
