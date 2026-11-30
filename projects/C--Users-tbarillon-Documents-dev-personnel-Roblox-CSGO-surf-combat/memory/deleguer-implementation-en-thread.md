---
name: deleguer-implementation-en-thread
description: "Déléguer une implémentation = nouveau thread T3 (t3_thread_launch), pas delegate_task ; delegate_task réservé à la recherche/revue"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 128b7dd9-038a-4bca-964f-87b3fefde639
  modified: 2026-11-17T15:43:49.832Z
---

Quand je délègue une **implémentation** (feature, correctif, tâche longue avec PR), je lance un thread T3 dédié (`t3_thread_launch`, worktree de la tâche) et non `delegate_task`. `delegate_task` / `Agent` restent pour la recherche, la lecture, les revues ou vérifications ponctuelles.

**Why :** l'utilisateur veut voir et piloter le travail d'implémentation dans son propre thread (corrigé le 2026-11-17 après une délégation de #499 par `delegate_task`).

**How to apply :** « je te laisse délégué selon ton jugement » sur une issue = `t3_thread_launch` (modèle adapté, brief complet), cf. skill `delegate`.
