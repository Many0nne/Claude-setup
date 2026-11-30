---
name: effets-tir-favoriser-3d
description: "effets de tir (VFX) : ce qui doit se lire comme un objet se fait en 3D (Parts néon, modèle en volume), pas en sprite plat ; planche externe comme référence et comparaison vue du tireur"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 00b84390-8bca-4b4d-800b-2a05b3a1dcbf
  modified: 2026-11-18T15:03:19.042Z
---

Pour un effet visuel de tir (ou tout VFX du même genre), tout élément qui doit se lire comme un objet (pastille,
composant, explosion, rosace…) se fait **en 3D** : Parts néon assemblées en code, ou modèle en volume (Blender, comme
PAN !). Les sprites plats ne servent qu'aux éclats brefs (étincelle) ; les Beams à ce qui suit le rayon.

**Why:** CIRCUIT (#567, 18/11/2026) : première version jugée « un peu simpliste » (pastilles en sprite, piste trop
brisée), puis « une sorte de composant 3D en cube, pas juste en 2D » ; refaite avec des cubes néon (arêtes + cœur,
pop et rotation), validée : « favoriser la 3D pour ce genre de chose, sinon c'est moche ». PAN ! avait déjà rejeté une
version plate.

**How to apply:** partir de la planche de concept (brief → IA externe, cf. [[skins-illustres-brief-ia-externe]]) et
lister soi-même tous ses éléments (au tir, le long du rayon, à l'impact) avant de coder ; comparer en vue du tireur ET
de côté sur captures de la démo avant de montrer. Vu du tireur, le rayon est en raccourci : l'effet doit exister au
canon et à l'impact (taille à l'impact proportionnelle à la distance de la caméra). Méthode détaillée et pièges :
`docs/assets.md`, « Effets du tir ».
