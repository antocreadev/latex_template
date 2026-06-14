# 🎓 Modèle académique LaTeX — *state of the art*

Un modèle LaTeX **bilingue (FR/EN)**, rigoureux et prêt à l'emploi pour tout
document académique exigeant — **thèse, mémoire, article long, monographie** —
au niveau attendu par les meilleures écoles et universités.

Fondé sur les standards modernes : **KOMA-Script `scrbook`**, **biblatex + biber**,
**glossaires**, **théorèmes**, typographie **Libertinus**, compilation
**LuaLaTeX**, et un **système agentic** (Claude Code) intégré.

## 🖼️ Aperçu

| Page de titre | Corps (maths, théorèmes, code) |
| :-----------: | :----------------------------: |
| <img src="docs/preview-titlepage.png" width="340" alt="Page de titre"> | <img src="docs/preview-body.png" width="340" alt="Page de contenu"> |

---

## ✨ Caractéristiques

| Domaine | Choix *state of the art* |
| ------- | ------------------------ |
| **Classe** | KOMA-Script `scrbook` (aire de texte typographique, reliure `BCOR`, `scrlayer-scrpage`) |
| **Moteur** | **LuaLaTeX** par défaut (Unicode, typographie française complète) ; pdfLaTeX/XeLaTeX supportés |
| **Police** | **Libertinus** (texte + sans + mono + **math** assorti) — bascule `lmodern` en une ligne |
| **Bibliographie** | **biblatex + biber**, style **alphabétique** `[Dup24]` — 6 styles prêts (IEEE, APA, auteur-année…) |
| **Bilingue** | bascule FR/EN en une variable (`babel`, `csquotes`, légendes, théorèmes, titres des listes) |
| **Glossaires** | `glossaries-extra` : acronymes, symboles, termes (méthode `noidx`, zéro dépendance ; bib2gls documenté) |
| **Maths** | `mathtools`, théorèmes bilingues à compteur partagé (`thmtools`), `siunitx`, `cleveref` |
| **Tableaux** | `booktabs` + `tabularray` |
| **Structure** | front/main/back matter modulaire (faux-titre, page de titre + jury, résumés FR/EN, déclaration, colophon…) |
| **Qualité** | `latexmk`, ChkTeX, `latexindent`, `pre-commit`, EditorConfig, CI GitHub Actions, VS Code |
| **PDF** | métadonnées ; **PDF/A + balisage accessibilité** en option (`\DocumentMetadata`) |
| **Agentic** | `CLAUDE.md` + 3 sous-agents + 3 commandes pour rédiger avec Claude Code |

---

## 🚀 Démarrage rapide

```sh
git clone https://github.com/antocreadev/latex_template.git
cd latex_template

# Installe LaTeX (macOS : Homebrew, AUCUN mot de passe ; Linux : apt/dnf/pacman)
./install.sh

# Compile (LuaLaTeX + biber)
make
```

Le PDF est généré dans `main.pdf`. 🎉

> **macOS** : `install.sh` installe `texlive` + `biber` via Homebrew, **sans sudo**.
> Compilation manuelle équivalente : `latexmk main.tex`.

---

## ✏️ Tout personnaliser : `config/settings.tex`

Un **seul fichier** centralise vos réglages :

```tex
\newcommand{\TemplateLang}{french}        % french | english
\newcommand{\TemplateFont}{libertinus}    % libertinus | lmodern
\newcommand{\AccentColorHTML}{1F4E79}     % couleur d'accent

\newcommand{\DocTitle}{...}
\newcommand{\DocAuthor}{...}
\newcommand{\DocDegree}{...}
\newcommand{\DocJury}{...}                 % membres du jury
% ... titre, université, dates, mots-clés FR/EN, licence ...
```

Puis rédigez le contenu dans `chapters/`, `frontmatter/`, `backmatter/`.

---

## 📁 Structure

```
latex_template/
├── main.tex                  # Assemble le document (front/main/back matter)
├── config/
│   ├── settings.tex          # ⚙️  VOS RÉGLAGES (langue, police, métadonnées)
│   ├── preamble.tex          # paquets (ordre maîtrisé)
│   ├── commands.tex          # macros & opérateurs maths
│   └── theorems.tex          # théorèmes bilingues
├── frontmatter/              # titre, jury, résumés FR/EN, remerciements…
├── chapters/                 # NN-slug.tex (un par chapitre) + _template.tex
├── backmatter/               # annexes, colophon
├── glossary/                 # acronymes, symboles, termes (+ glossary.bib)
├── bib/
│   ├── references.bib        # base bibliographique
│   └── STYLES.md             # changer de style de citation
├── figures/                  # images
├── install.sh  Makefile  .latexmkrc
├── .chktexrc  .editorconfig  .latexindent.yaml  .pre-commit-config.yaml
├── .github/workflows/build.yml         # CI : compile + lint + word count
├── .vscode/                            # réglages LaTeX Workshop
├── CLAUDE.md                           # contexte agentic
└── .claude/agents|commands/            # sous-agents & commandes Claude Code
```

Ajouter un chapitre : copiez `chapters/_template.tex`, puis ajoutez
`\include{chapters/NN-slug}` dans `main.tex` (ou utilisez la commande
`/newchapter`).

---

## 🛠️ Commandes `make`

| Commande | Effet |
| -------- | ----- |
| `make` | Compile `main.pdf` (LuaLaTeX) |
| `make pdflatex` | Compile avec pdfLaTeX |
| `make watch` | Recompilation automatique à chaque sauvegarde |
| `make wordcount` | Nombre de mots du corps |
| `make lint` | Analyse statique ChkTeX |
| `make fmt` | Formate les `.tex` (latexindent) |
| `make view` | Ouvre le PDF (macOS) |
| `make clean` / `make distclean` | Nettoyage |

---

## 📚 Citations (biblatex)

Style par défaut : **alphabétique** (`[Dup24]`). Dans le texte :

```tex
\autocite{dupont:2024:deep}          % [Dup24]
\textcite{knuth:1997:taocp}          % Knuth [Knu97]
```

Ajoutez vos références dans `bib/references.bib` (clé `auteur:année:motcourt`,
champs `date=`, `journaltitle=`, `langid=`, `doi=`). Pour changer de style
(IEEE, APA, auteur-année, Nature…), voir [`bib/STYLES.md`](bib/STYLES.md).

## 🔤 Glossaire, acronymes, symboles

```tex
\gls{ml}            % « machine learning (ML) » puis « ML »
\gls{sym:theta}     % symbole θ (et l'ajoute à la liste des symboles)
```

Définitions dans `glossary/`. Méthode par défaut sans aucun outil externe ;
passage à **bib2gls** documenté dans [`glossary/README.md`](glossary/README.md).

## 📐 Théorèmes bilingues

```tex
\begin{theorem}[Optimum global]\label{thm:x} ... \end{theorem}
\begin{definition}[Convexité]\label{def:x} ... \end{definition}
```

Les libellés (Théorème/Theorem…) basculent selon `\TemplateLang`, avec un
compteur partagé numéroté par chapitre.

---

## 🤖 Système agentic (Claude Code)

Le dépôt est prêt pour la rédaction assistée par [Claude Code](https://claude.com/claude-code) :

- **`CLAUDE.md`** : contexte, commandes de build, conventions de rédaction.
- **Sous-agents** (`.claude/agents/`) :
  - `citation-checker` — audite citations et `references.bib` ;
  - `latex-proofreader` — relecture typographique (lecture seule) ;
  - `build-fixer` — compile et corrige les erreurs.
- **Commandes** (`.claude/commands/`) : `/newchapter`, `/cite`, `/build`.

---

## ⚙️ Moteurs & remarques

- **LuaLaTeX (défaut, recommandé)** : Unicode natif, fontspec/Libertinus,
  typographie française complète (espaces fines avant `: ; ! ?`) et `cleveref`
  pleinement fonctionnel.
- **pdfLaTeX** (`make pdflatex`) : en français, `babel` rend `:` actif, ce qui
  entre en conflit avec `cleveref` sur les labels contenant `:`. Le template
  active donc `shorthands=off` sous pdfLaTeX (la compilation fonctionne ;
  l'espacement fin avant la ponctuation haute doit être saisi manuellement).
  **Pour le français, préférez LuaLaTeX.**
- **PDF/A + accessibilité** : décommentez la ligne `\DocumentMetadata{...}` en
  tête de `main.tex` (TeX Live ≥ 2024, LuaLaTeX recommandé).

---

## 📜 Licence

[MIT](LICENSE). Créé par [antocreadev](https://github.com/antocreadev).
