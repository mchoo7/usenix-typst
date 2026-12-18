# Typst Style File for USENIX Papers

This is a Typst port of "LaTeX style file for USENIX papers" from the [USENIX website](https://www.usenix.org/conferences/author-resources/paper-templates).
`usenix.tex` and `usenix.sty` are unmodified files from the website and are exempt from the BSD-2-Clause licensing by me.

You only need `usenix.typ` and `plain.csl` to write documents in USENIX style with Typst.
`main.typ` is available as a template that produces an equivalent PDF output of `usenix.tex`.

The rest of the files are for developing the Typst style file and are not needed for using `usenix.typ`.
`make` will compile PDF files from `usenix.tex` and `main.typ` then generate `comparison.pdf` which puts LaTeX and Typst templates side-by-side for comparison.
The outputs should be the same.