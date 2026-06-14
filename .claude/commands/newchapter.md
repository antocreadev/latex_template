---
description: Crée un nouveau chapitre et l'intègre dans main.tex
argument-hint: <NN> <slug> "<Titre>"
allowed-tools: Read, Write, Edit, Bash
---

Crée un nouveau chapitre pour ce document.

Arguments : numéro=$1, slug=$2, titre=$3 (soit « $ARGUMENTS »).

Étapes :
1. Copie `chapters/_template.tex` vers `chapters/$1-$2.tex`.
2. Mets son `\chapter{...}` à $3 et son `\label{chap:$2}`.
3. Insère `\include{chapters/$1-$2}` dans `main.tex` dans l'ordre numérique
   (après le chapitre de numéro immédiatement inférieur).
4. Lance `make` et confirme que le chapitre apparaît dans la table des matières.

Rends le chemin du nouveau fichier et la ligne ajoutée à `main.tex`.
