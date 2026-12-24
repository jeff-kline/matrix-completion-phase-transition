.PHONY: paper lean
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

lean:
	@mkdir -p build
	cd lean && lake exe cache get && bash scripts/build.sh MCThreshold
	cd lean && lake env lean MCThresholdAudit.lean | grep . > ../build/lean-axioms.txt
	cmp build/lean-axioms.txt evidence/lean-axioms.txt && echo "MATCH: Lean axiom report equals evidence/lean-axioms.txt"
