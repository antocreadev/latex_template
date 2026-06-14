# Glossaire, acronymes et symboles

Le template gère trois listes via **`glossaries-extra`** :

| Liste | Fichier source | Commande de citation |
| ----- | -------------- | -------------------- |
| Acronymes | `acronyms.tex` (`\newacronym`) | `\gls{ml}`, `\Gls{ml}`, `\glspl{ml}` |
| Symboles  | `symbols.tex` (`\newglossaryentry[type=symbols]`) | `\glssymbol{sym:R}` |
| Termes    | `terms.tex` (`\newglossaryentry`) | `\gls{wireframe}` |

## Méthode par défaut : `noidx` (zéro dépendance)

Le template appelle `\makenoidxglossaries` : le tri est fait **entièrement par
LaTeX**, sans `makeindex`, sans `bib2gls`, sans Java. Il suffit de compiler
deux fois (`make pdf` s'en occupe). C'est robuste et portable — idéal pour
démarrer.

## Méthode avancée : `bib2gls` (recommandée pour les gros glossaires)

`bib2gls` (livré avec TeX Live, nécessite **Java**) trie et sélectionne les
entrées beaucoup plus efficacement, à partir de `glossary.bib`.

Pour basculer :

1. Dans `config/preamble.tex`, remplacez
   ```tex
   \usepackage[acronym,symbols]{glossaries-extra}
   \makenoidxglossaries
   ```
   par
   ```tex
   \usepackage[record,abbreviations,symbols]{glossaries-extra}
   \GlsXtrLoadResources[src=glossary/glossary]
   ```
2. Dans `main.tex`, remplacez les `\printnoidxglossary[...]` par
   `\printunsrtglossary[...]`.
3. Le `.latexmkrc` fourni détecte déjà `bib2gls` et l'exécute automatiquement.

Voir la documentation : <https://www.dickimaw-books.com/software/bib2gls/>.
