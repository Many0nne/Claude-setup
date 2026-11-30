---
name: doc-poc-a-ma-charge
description: "Claude est responsable du projet de POC d'indexation réseau : doc, merges, issues, corrections"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 8489366a-8256-47f6-83bd-bd1a2329ef0a
  modified: 2026-11-26T12:47:38.405Z
---

L'utilisateur m'a confié la gestion de la doc du POC (13/11/2026), puis la responsabilité du projet (26/11/2026) : « tu peux merge et tu peux créer des issues / corriger les points trouvés, tu es responsable du projet ».

**Why:** il ne veut pas avoir à demander chaque mise à jour de doc, chaque merge ni chaque ticket.
**How to apply:**
- à chaque décision, résultat ou changement de comportement, mettre à jour la doc concernée (docs/besoin.md, docs/besoins-materiels.md, README) dans le même commit ;
- merger mes PR une fois vérifiées (tests OK), puis nettoyer worktree et branche locale ;
- corriger directement les points trouvés hors périmètre quand c'est faisable, sinon ouvrir une issue ;
- les vraies décisions de produit (ce qui est indexé, UX) restent à lui faire trancher.

Voir [[poc-indexation-reseau]].
