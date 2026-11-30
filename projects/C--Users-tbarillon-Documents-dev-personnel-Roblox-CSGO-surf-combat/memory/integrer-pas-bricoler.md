---
name: integrer-pas-bricoler
description: "Voir une feature en jeu = l'intégrer pour de vrai (inventaire, équipement, sauvegarde), pas la poser à la main dans Studio"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 7b8a59d6-7671-4291-bf6c-13f5f4fdd80f
  modified: 2026-11-14T01:53:01.467Z
---

Quand l'utilisateur veut « voir en jeu » un contenu (skins #268), il attend l'intégration réelle dans les systèmes du
jeu (items du catalogue `InventoryRules`, choix à l'écran d'équipement, sauvegarde, rendu 1P/3P/accueil), pas un aperçu
posé à la main dans Studio via le MCP. Le 2026-11-14, un aperçu des skins posé sur les SurfaceAppearance des viewmodels
a été refusé : « il faut ajouter les skins dans l'inventaire correctement pas juste les appliquer ».

**Why:** un bricolage Studio ne dit rien du ressenti réel (choix, menu, partie) et se perd à la reconnexion Rojo.

**How to apply:** pour juger un contenu en jeu, brancher d'abord le chemin normal (catalogue, équipement, rendu), même
minimal ; un aperçu Studio ne sert qu'à ma propre vérification, et je le présente comme tel. Lié à
[[ui-prototyper-dans-le-moteur]].
