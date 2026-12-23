.PHONY: paper
PDFLATEX ?= pdflatex
export SOURCE_DATE_EPOCH = 1798048800
export FORCE_SOURCE_DATE = 1
export TZ = UTC
export TEXINPUTS = paper/:

paper:
	@mkdir -p build
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	cp build/main.pdf paper/main.pdf
