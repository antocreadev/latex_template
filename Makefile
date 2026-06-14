# =====================================================================
#  Makefile — compilation du document académique
# ---------------------------------------------------------------------
#  make            -> compile main.pdf (LuaLaTeX, moteur par défaut)
#  make pdflatex   -> compile avec pdfLaTeX (voir README pour le français)
#  make watch      -> recompile à chaque sauvegarde
#  make wordcount  -> nombre de mots du corps
#  make lint       -> analyse statique ChkTeX
#  make fmt        -> formate les .tex avec latexindent
#  make view       -> ouvre le PDF (macOS)
#  make clean      -> supprime les fichiers temporaires
#  make distclean  -> supprime aussi le PDF
# =====================================================================

MAIN     = main
LATEXMK  = latexmk
TEXCOUNT = texcount
CHKTEX   = chktex
# Avertissements ChkTeX silencés (espacement français, inter-phrases, etc.)
CHKTEX_N = -n1 -n8 -n13 -n17 -n24 -n26 -n36

# Localise une distribution TeX courante (Homebrew, MacTeX/BasicTeX, TinyTeX)
export PATH := /opt/homebrew/bin:/usr/local/bin:/Library/TeX/texbin:$(HOME)/.TinyTeX/bin/universal-darwin:$(PATH)

.PHONY: all pdf pdflatex watch wordcount lint fmt view clean distclean help

all: pdf

## pdf : compilation LuaLaTeX (défaut)
pdf:
	$(LATEXMK) $(MAIN).tex

## pdflatex : compilation pdfLaTeX
pdflatex:
	$(LATEXMK) -pdf $(MAIN).tex

## watch : recompilation continue
watch:
	$(LATEXMK) -pvc $(MAIN).tex

## wordcount : nombre de mots (corps, fichiers inclus)
wordcount:
	$(TEXCOUNT) -inc -sum -q -1 $(MAIN).tex

## lint : analyse statique
lint:
	$(CHKTEX) -q $(CHKTEX_N) $(MAIN).tex

## fmt : formatage latexindent (en place)
fmt:
	@command -v latexindent >/dev/null 2>&1 || { \
	  echo "latexindent introuvable. macOS : brew install latexindent"; exit 1; }
	latexindent -s -wd -l .latexindent.yaml -m $(MAIN).tex \
	  $(wildcard config/*.tex chapters/*.tex frontmatter/*.tex backmatter/*.tex)
	@find . -name '*.bak*' -delete

## view : ouvre le PDF (macOS)
view: pdf
	open $(MAIN).pdf

## clean : supprime les fichiers auxiliaires
clean:
	$(LATEXMK) -c
	@find . -name '*.aux' -delete

## distclean : supprime aussi le PDF
distclean:
	$(LATEXMK) -C
	@find . -name '*.aux' -delete

## help : liste les cibles
help:
	@grep -E '^## ' $(MAKEFILE_LIST) | sed 's/^## /  /'
