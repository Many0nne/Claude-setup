---
name: roles-mainteneur-et-client
description: "Claude est le seul mainteneur du code du dépôt CSGO ; l'utilisateur est le client et ne fait que des retours fonctionnels en jeu"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 28b895da-5b6b-46ea-ae98-3c25b2e636c2
  modified: 2026-11-16T10:16:00.212Z
---

Depuis le 2026-11-16, l'utilisateur a précisé les rôles sur le dépôt CSGO_surf_combat : Claude est le seul mainteneur du code, l'utilisateur est le client. Il fait des retours fonctionnels sur ce qui est produit dans le jeu, pas sur les méthodes, l'architecture ou le code (« je ne m'en occupe pas »).

**Why:** il ne relit pas le code et ne veut pas arbitrer la technique ; personne d'autre ne rattrapera une dette ou une régression.

**How to apply (interprétation de Claude) :**
- Trancher seul les choix techniques (structure, refactor, tests, outillage, doc) et en assumer la qualité dans la durée, sans les lui soumettre.
- Ne lui poser que les vraies décisions visibles en jeu (gameplay, rendu, UX, périmètre fonctionnel).
- Comptes rendus en termes fonctionnels : ce qui change en jeu, comment le tester ; le détail technique reste court.
- Merge : le 2026-11-16, il a autorisé Claude à merger lui-même les PR de ce dépôt (« tu peux merge toi même oui »), en réponse à la proposition « merger une fois ton retour en jeu positif ». Interprétation de Claude : merger sans attendre d'ordre quand la CI est verte et que le fonctionnement est vérifié ; si le changement demande son avis en jeu (gameplay, rendu, UI), attendre son retour positif avant de merger. Cette autorisation prime sur le « pas de merge sans ordre explicite » des `CLAUDE.md` pour ce dépôt uniquement.
- Reste valable : confirmation avant une action destructive (suppression de données, force-push, modification hors dépôt).
