# Changer de style bibliographique

Le style par défaut est **`alphabetic`** (appels `[Dup24]`). Pour en changer,
éditez le bloc `biblatex` dans `config/preamble.tex` puis recompilez
(`make pdf` relance `biber` automatiquement).

| Discipline / usage | Ligne `\usepackage[...]{biblatex}` | Paquet requis |
| ------------------ | ---------------------------------- | ------------- |
| **Alphabétique** (défaut) | `style=alphabetic, sorting=anyt` | cœur biblatex |
| **Informatique / ingénierie (IEEE)** | `style=ieee, sortcites=true` | `biblatex-ieee` |
| **Numérique par ordre d'apparition** | `style=numeric-comp, sorting=none` | cœur biblatex |
| **Auteur-année (sciences humaines)** | `style=authoryear-comp, sorting=nyt, dashed=false` | cœur biblatex |
| **APA 7e** | `style=apa` + `\DeclareLanguageMapping{...}{...-apa}` | `biblatex-apa` |
| **Nature** (numérique exposant) | `style=nature, sorting=none` | `biblatex-nature` |

Exemples prêts à coller :

```tex
% IEEE
\usepackage[backend=biber,style=ieee,sortcites=true,backref=true,
  hyperref=true,giveninits=true,maxbibnames=99,maxcitenames=2,
  isbn=false,doi=true,url=false]{biblatex}

% Auteur-année
\usepackage[backend=biber,style=authoryear-comp,sorting=nyt,dashed=false,
  backref=true,hyperref=true,uniquename=init,maxcitenames=2]{biblatex}
```

> ⚠️ Gardez `\addbibresource{bib/references.bib}` dans `main.tex` et utilisez
> toujours `\autocite{clé}` / `\textcite{clé}` dans le texte.
