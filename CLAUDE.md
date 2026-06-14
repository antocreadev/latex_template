# CLAUDE.md

Instructions pour Claude Code (et tout agent) travaillant dans ce dépôt.

## Projet
Modèle de document académique **bilingue (FR/EN)**, rigueur « grande école »,
fondé sur **KOMA-Script `scrbook`**, **biblatex/biber** (style *alphabetic*),
**glossaries-extra**, théorèmes bilingues, PDF accessible. Tout type de document
académique (thèse, mémoire, article long, monographie). Source de vérité :
`main.tex`. **Moteur par défaut : LuaLaTeX.**

## Commandes de build (À UTILISER — ne jamais appeler lualatex/pdflatex à la main)
- `make`            : compile `main.pdf` (LuaLaTeX → biber → LuaLaTeX×2)
- `make pdflatex`   : variante pdfLaTeX
- `make watch`      : recompilation continue
- `make wordcount`  : nombre de mots du corps
- `make lint`       : ChkTeX
- `make fmt`        : latexindent (à lancer avant de committer)
- `make clean` / `make distclean`

En cas d'échec, **lire `main.log`** (chercher `^! `, `LaTeX Error`,
`Undefined control sequence`) AVANT de modifier les sources. Pour la
bibliographie, lire `main.blg` (sorties biber).

## Structure des fichiers
- `main.tex`               assemble tout (front/main/back matter, includes)
- `config/settings.tex`    ⚙️ RÉGLAGES UTILISATEUR (langue, police, métadonnées, jury)
- `config/preamble.tex`    chargement des paquets — **ordre critique**
- `config/commands.tex`    macros sémantiques & opérateurs maths
- `config/theorems.tex`    environnements de théorèmes bilingues
- `frontmatter/`           titre, résumés FR/EN, remerciements, déclaration…
- `chapters/NN-slug.tex`   un fichier par chapitre, `\include` depuis main.tex
- `backmatter/`            annexes, colophon
- `glossary/`              acronymes, symboles, termes (+ glossary.bib pour bib2gls)
- `bib/references.bib`     LA base bibliographique (la seule)
- `figures/`               images (PDF/SVG vectoriels de préférence)

## Conventions de rédaction
- **Langue** : suit `\TemplateLang` (`config/settings.tex`). Texte bilingue dans
  les fichiers d'infrastructure via `\lang{FR}{EN}`.
- **Citations** : `\autocite{clé}` ou `\textcite{clé}` — jamais `\cite` brut.
  Toute nouvelle référence va dans `bib/references.bib`, clé `auteur:année:motcourt`.
  Champs modernes : `date=` (pas `year=`), `journaltitle=`, `langid=`, `doi=`.
- **Références croisées** : `\cref{...}` / `\Cref{...}` (cleveref) — jamais `\ref` brut.
- **Acronymes / termes / symboles** : `\gls{...}` (jamais l'expansion en dur).
  Définir dans `glossary/acronyms.tex|terms.tex|symbols.tex`.
- **Une phrase par ligne** (diffs git propres). Voix active. UTF-8.

## À FAIRE / À NE PAS FAIRE
- NE PAS inventer de référence ni de clé BibTeX. Si une source manque, le signaler.
- NE PAS changer le sens d'une phrase quand on ne demande qu'une correction typographique.
- NE PAS éditer les fichiers générés (`*.aux`, `*.bbl`, `main.pdf`).
- NE PAS désactiver des paquets « pour que ça compile » sans expliquer pourquoi.
- Caractères accentués : toujours en UTF-8 littéral (la chaîne LuaLaTeX les gère).

## Ajouter un chapitre
1. `cp chapters/_template.tex chapters/NN-slug.tex`
2. Régler `\chapter{…}` et `\label{chap:slug}`.
3. Ajouter `\include{chapters/NN-slug}` dans `main.tex` (ordre de lecture).
4. `make` et vérifier la présence dans la table des matières.
(La commande `/newchapter` automatise ces étapes.)

## Agents & commandes disponibles
- `.claude/agents/citation-checker.md`  — audite citations et `references.bib`
- `.claude/agents/latex-proofreader.md` — relecture typographique (lecture seule)
- `.claude/agents/build-fixer.md`       — compile et corrige les erreurs
- `.claude/commands/newchapter.md`, `cite.md`, `build.md`
