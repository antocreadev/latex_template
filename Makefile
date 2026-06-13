# Makefile — compilation du rapport
# Cibles :  make            -> compile main.pdf
#           make watch      -> recompile à chaque sauvegarde
#           make clean      -> supprime les fichiers temporaires
#           make distclean  -> supprime aussi le PDF
#           make view       -> ouvre le PDF (macOS)

MAIN    = main
LATEXMK = latexmk
FLAGS   = -pdf -interaction=nonstopmode -file-line-error

# Ajoute TeX au PATH (BasicTeX sur macOS) si nécessaire
export PATH := /Library/TeX/texbin:$(PATH)

.PHONY: all watch clean distclean view

all: $(MAIN).pdf

$(MAIN).pdf: $(MAIN).tex config.tex $(wildcard Includes/*.tex)
	$(LATEXMK) $(FLAGS) $(MAIN).tex

watch:
	$(LATEXMK) $(FLAGS) -pvc $(MAIN).tex

clean:
	$(LATEXMK) -c
	rm -f $(MAIN).fls $(MAIN).fdb_latexmk

distclean: clean
	rm -f $(MAIN).pdf

view: all
	open $(MAIN).pdf
