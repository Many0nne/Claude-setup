---
name: feedback-migrations-prod
description: "NOP en prod - migrations schema seul, reprise de donnees par commande de gestion + CC_PYTHON_MANAGE_TASKS, jamais modifier une migration deja sur main"
metadata:
  node_type: memory
  type: feedback
  originSessionId: b2912263-37ee-45b5-a39e-0b346b22d9b2
  modified: 2026-11-24T10:12:06.756Z
---

Depuis le 24/11/2026 (outil NOP en prod), vigilance maximale sur toute migration back, creee ou corrigee :
- schema seul : jamais de `RunPython` ni d'appel a une methode/service/commande dans la migration ;
- reprise de donnees = commande de gestion idempotente, a ajouter a `CC_PYTHON_MANAGE_TASKS` (variable Clever Cloud, preprod ET prod : le signaler a l'utilisateur dans "Bloque sur toi", c'est lui qui la modifie) et a la fin de `clevercloud/sync_preprod_db.sh` ;
- une migration deja sur `main` ne se modifie jamais : corriger par une nouvelle migration.

**Why:** les migrations tournent au demarrage de chaque instance (`pre_run.sh`) ; une erreur bloque la prod. L'erreur etait revenue plusieurs fois (0077, 0084/#480).

**How to apply:** garde-fou automatique `app/tests/test_migrations_schema_seul.py` (PR back #524) ; relire chaque migration generee avant commit, et dans la PR lister la variable Clever Cloud a mettre a jour s'il y a une nouvelle commande.
