---
name: project-fixtures-reference-prod
description: NOP back - les fixtures de référence sont rechargées en prod au redémarrage de la VM ; un nouveau champ de référentiel y arrive par la fixture
metadata:
  node_type: memory
  type: project
  originSessionId: ebf8e231-d5bc-449f-9859-b1c785dae5dc
  modified: 2026-11-26T09:01:32.574Z
---

En prod (Clever Cloud), les fixtures de référence (`DEFAULT_FIXTURES` de `fixtures/config.py`, ex. `definitionquestionbudget`, `lignebudget`) sont rechargées quand la VM est remontée. Un champ ajouté à une table de référence prend donc la valeur de la fixture, sans commande de reprise. Ce n'est pas visible dans `clevercloud/README.md` (qui ne cite que `CC_PYTHON_MANAGE_TASKS` et `pre_run.sh`).

**Why:** en review de la PR back #536 (26/11/2026), j'avais signalé à tort « référentiel jamais chargé en prod » ; l'utilisateur a précisé ce mécanisme.

**How to apply:** en review, ne pas signaler l'absence de reprise de données pour une modification d'une table de référence livrée par sa fixture. La règle des migrations ([[feedback-migrations-prod]]) vaut toujours pour les données des organisations (saisies, projets).
