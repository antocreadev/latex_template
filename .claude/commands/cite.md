---
description: Trouve ou ajoute une entrée BibTeX et renvoie l'appel \autocite à coller
argument-hint: <auteur / titre / DOI / clé>
allowed-tools: Read, Edit, Grep, Bash
---

L'utilisateur veut citer : $ARGUMENTS

1. Cherche dans `bib/references.bib` une entrée correspondante (auteur, titre,
   année, DOI).
2. Si trouvée : renvoie la clé existante et l'appel prêt à coller `\autocite{clé}`.
3. Si absente : signale-le. Si l'utilisateur a fourni une entrée BibTeX complète
   ou un DOI, ajoute-la à `bib/references.bib` avec la convention de clé
   `auteur:année:motcourt` et des champs modernes (`date=`, `journaltitle=`,
   `langid=`, `doi=`), puis valide avec
   `biber --tool --validate-datamodel bib/references.bib` et rapporte les
   avertissements.

N'invente jamais de données bibliographiques. Si un champ n'est pas vérifiable,
laisse-le vide et signale-le.
