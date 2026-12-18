.PHONY: compare
compare: comparison.pdf

main.pdf: main.typ usenix.typ plain.csl
	typst compile main.typ $@

# The upstream TeX file imports usenix2019_v3.sty. Stage our copy under that
# name and let LaTeX generate its embedded .bib in a private build directory.
# If TeX Live hasn't generated pdftex.map, use the installed base font maps.
usenix.pdf: usenix.tex usenix.sty
	@set -eu; build=$$(mktemp -d); trap 'rm -rf "$$build"' EXIT; \
	cp usenix.tex "$$build/"; cp usenix.sty "$$build/usenix2019_v3.sty"; \
	(cd "$$build"; \
	  if ! kpsewhich -progname=pdflatex pdftex.map >/dev/null; then \
	    cat "$$(kpsewhich ps2pk35.map)" "$$(kpsewhich cm.map)" > pdftex.map; \
	    export TEXFONTMAPS="$$PWD:"; \
	  fi; \
	  run_tex() { pdflatex -interaction=nonstopmode -halt-on-error usenix.tex; }; \
	  run_tex; bibtex usenix; run_tex; run_tex); \
	cp "$$build/usenix.pdf" $@

comparison.pdf: compare.typ usenix.pdf main.pdf
	typst compile compare.typ $@
