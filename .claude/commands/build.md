---
description: Compile le PDF et fait remonter les erreurs du log
allowed-tools: Bash, Read, Grep
---

Contexte de compilation :

!`make 2>&1 | tail -n 40`

Fin du log :

!`tail -n 60 main.log 2>/dev/null`

Si la compilation a réussi, confirme-le et donne le nombre de mots
(`make wordcount`). Si elle a échoué, identifie la première vraie erreur dans le
log ci-dessus, explique la cause racine et propose le correctif minimal
(ou délègue à l'agent `build-fixer`).
