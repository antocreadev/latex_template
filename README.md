# 📄 Template de rapport de stage — LaTeX

Un template **LaTeX** propre, léger et prêt à l'emploi pour rédiger un rapport
de stage à l'**Università di Corsica Pasquale Paoli** (ou n'importe quelle autre
université — tout est paramétrable).

- ✅ **Installation en une commande** (macOS & Linux)
- ✅ **Toutes vos infos au même endroit** : un seul fichier `config.tex`
- ✅ **Page de garde automatique**, en-têtes/pieds de page, table des matières et table des figures
- ✅ **Aucune image lourde requise** : logo entreprise dessiné en placeholder tant que vous n'avez pas le vôtre
- ✅ `make` pour compiler, `make watch` pour la recompilation automatique

---

## 🚀 Démarrage rapide

```sh
# 1. Récupérer le template
git clone https://github.com/antocreadev/latex_template.git
cd latex_template

# 2. Installer LaTeX et tout le nécessaire (demande votre mot de passe)
./install.sh

# 3. Compiler
make
```

Le PDF est généré dans `main.pdf`. C'est tout. 🎉

> L'installateur télécharge BasicTeX (macOS) ou les paquets TeX Live (Linux),
> installe les dépendances du template, puis lance une **compilation de test**
> pour vérifier que tout fonctionne.

### Compilation manuelle (sans `make`)

```sh
latexmk -pdf main.tex
```

### Alternative ultra-simple : Tectonic (sans sudo)

Si vous ne voulez rien installer dans le système, [Tectonic](https://tectonic-typst.dev/)
est un moteur LaTeX autonome qui télécharge tout seul les paquets nécessaires :

```sh
brew install tectonic   # macOS  (Linux : voir le site officiel)
tectonic main.tex        # génère main.pdf
```

Le template est compatible avec **pdfLaTeX** comme avec **XeLaTeX / LuaLaTeX / Tectonic**.

---

## ✏️ Personnaliser votre rapport

Tout se passe dans **`config.tex`** : modifiez seulement les valeurs entre
accolades.

```tex
\newcommand{\studentName}{Jean Dupont}
\newcommand{\companyName}{ACME Corp}
\newcommand{\internshipPeriod}{Du 1 avril au 30 mai 2026}
% ...
```

Puis rédigez le contenu dans les fichiers du dossier `Includes/`.

### Ajouter le logo de votre entreprise

1. Déposez votre image dans `Includes/Images/` (ex. `logo-entreprise.png`).
2. Dans `config.tex`, commentez la ligne du placeholder et décommentez celle-ci :

```tex
\newcommand{\companyLogo}{\includegraphics[width=0.22\textwidth]{Includes/Images/logo-entreprise.png}}
```

---

## 📁 Structure du projet

```
latex_template/
├── main.tex            # Document principal (assemble tout)
├── config.tex          # ⚙️  VOS INFOS — à modifier en priorité
├── install.sh          # Installateur LaTeX (macOS & Linux)
├── Makefile            # make / make watch / make clean / make view
├── README.md
├── LICENSE
└── Includes/
    ├── Images/
    │   └── logo-universite.png
    ├── pageGarde.tex       # Page de garde (auto depuis config.tex)
    ├── nonPlagiat.tex      # Engagement de non-plagiat
    ├── noteLecture.tex     # Note de lecture
    ├── remerciements.tex   # Remerciements
    ├── synthese.tex        # Synthèse / résumé
    ├── introduction.tex    # Introduction
    ├── contexte.tex        # Contexte & cahier des charges
    ├── realisation.tex     # Réalisation
    ├── bilan.tex           # Bilan et critique
    ├── conclusion.tex      # Conclusion
    └── webographie.tex     # Webographie
```

Pour **ajouter une section**, créez `Includes/ma-section.tex` puis ajoutez la
ligne `\include{Includes/ma-section}` au bon endroit dans `main.tex`.

---

## 🛠️ Commandes `make`

| Commande        | Effet                                            |
| --------------- | ------------------------------------------------ |
| `make`          | Compile `main.pdf`                               |
| `make watch`    | Recompile automatiquement à chaque sauvegarde    |
| `make view`     | Ouvre le PDF (macOS)                             |
| `make clean`    | Supprime les fichiers temporaires                |
| `make distclean`| Supprime aussi le PDF                            |

---

## 💡 VS Code (optionnel)

1. Installez l'extension **LaTeX Workshop**.
2. Elle utilise `latexmk` (déjà installé par `install.sh`) : ouvrez `main.tex`,
   la compilation se fait à la sauvegarde et l'aperçu PDF est intégré.

---

## ❓ Dépannage

- **`latexmk: command not found`** → ouvrez un nouveau terminal, ou ajoutez TeX
  au PATH : `export PATH="/Library/TeX/texbin:$PATH"` (macOS).
- **Un paquet manque à la compilation** → installez-le :
  `sudo tlmgr install <nom-du-paquet>` (macOS).
- **Caractères accentués cassés** → vérifiez que vos fichiers sont enregistrés
  en **UTF-8**.

---

## 📜 Licence

Distribué sous licence [MIT](LICENSE). Utilisez-le librement pour vos rapports.

Créé par [antocreadev](https://github.com/antocreadev).
