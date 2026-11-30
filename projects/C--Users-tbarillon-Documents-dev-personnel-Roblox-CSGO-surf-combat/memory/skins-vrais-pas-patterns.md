---
name: skins-vrais-pas-patterns
description: "Les skins d'arme actuels (motifs générés et réappliqués par make_skins.py) sont à refaire en vrais skins dessinés"
metadata:
  node_type: memory
  type: feedback
  originSessionId: a5882a1e-0a0a-4110-a6d4-386b77069c72
  modified: 2026-11-15T23:38:16.183Z
---

Les skins d'arme existants (couchant, impact, recuit, releve, sillage, strate) ne conviennent pas : ce sont des motifs
calculés et réappliquables d'une arme à l'autre, pas de vrais skins. L'utilisateur veut « revoir le travail pour créer
de vrais skins » (2026-11-16, #403).

**Why:** retour explicite pendant #403, en écartant la partie skins de la nouvelle AWP.

**How to apply:** ne pas se contenter de porter les 6 skins actuels sur un nouveau modèle (AWP de #403, PR #416) ni de
générer d'autres motifs par script ; pour toute tâche de skins, proposer d'abord une démarche de vrai skin (références,
dessin par pièce) et la faire valider. Voir [[modeles-skins-blender-pas-threejs]].
