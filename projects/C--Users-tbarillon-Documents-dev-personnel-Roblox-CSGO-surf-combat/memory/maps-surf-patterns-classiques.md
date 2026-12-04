---
name: maps-surf-patterns-classiques
description: "Maps de surf combat : recopier une map classique de CS depuis ses brushes .bsp (ski_2, 03/12/2026 ; la doc du dépôt ne nomme plus la source, choix de l'utilisateur du 03/12) ; la collision maillée du port CS2 a donné une map injouable"
metadata:
  node_type: memory
  type: feedback
  originSessionId: bd72c044-8801-4ada-b61d-2ef74efadc0d
  modified: 2026-12-03T20:14:19.127Z
---

Pour une map de surf combat, l'utilisateur veut une **map célèbre de CS recopiée**, pas un plan inventé, ni même un plan original bâti sur ses cotes. Le 03/12/2026, il a demandé de recopier surf_ski_2 (map de surf communautaire Source, pas une map officielle de CS:GO ; port CS:GO communautaire « surf_ski_2_GO »), comme Dizzy l'est de ar_dizzy, ce qui a remplacé en cours de route l'issue #649 (« plan à nous, aucune géométrie reprise »).

Une première version, relevée sur la collision maillée du port CS2 (.vpk), a été jugée « très mal faite, impossible à jouer » : blocs imbriqués, murs dans les rampes, éléments parasites. L'utilisateur a alors demandé un modèle three.js de référence propre, pour qu'une autre session reconstruise la map à partir de lui.

**Why :** les deux maps inventées (Le Huit #636, Le Col #646) ont été retirées. Ensuite, une vérification par couverture (rayons, aucun trou) avait été présentée comme suffisante, alors que la map n'avait jamais été surfée.

**How to apply :** partir des **brushes du .bsp Source** (CS:GO ou CS:S, GameBanana), jamais d'une collision maillée. Échelle uniforme de 0,12 stud par unité Source. Comparer le rendu aux captures publiées sous la même pose avant de montrer quoi que ce soit, et mesurer un passage en surf avant d'annoncer la map jouable. Adapter d'abord à nos règles, puis ouvrir une issue pour se rapprocher de l'original. Voir [[map-surf-combat-courbes]] et [[maps-place-pour-le-bhop]].
