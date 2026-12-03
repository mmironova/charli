# Build the paper. Figures are made by the scripts in ../scripts into $DETOPT_RUNS and only
# copied here (paper/figures/ is not tracked).
RUNS ?= $(or $(DETOPT_RUNS),/global/cfs/cdirs/atlas/mironova/detector_opt/outputs)
D = $(RUNS)/_difftracker
FIGURES = $(D)/delphes_grid.png $(D)/validation.png $(D)/fronts/fronts.pdf \
          $(D)/fronts/allocations.pdf $(D)/fronts/thinfilm.pdf $(D)/fronts/elasticities.tex \
          $(D)/physics_bridge.pdf

main.pdf: main.tex references.bib figures
	pdflatex -interaction=nonstopmode main && bibtex main && pdflatex -interaction=nonstopmode main && pdflatex -interaction=nonstopmode main

figures:
	mkdir -p figures && cp $(wildcard $(FIGURES)) figures/

clean:
	rm -rf figures main.aux main.bbl main.blg main.log main.out main.pdf

.PHONY: figures clean
