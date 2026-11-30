---
name: sprint-review-workflow
description: Fling a Dummy runs in sprints since 2026-11-21 — no per-task play tests; user plays only at sprint reviews with a change list
metadata:
  node_type: memory
  type: feedback
  originSessionId: a9a74e46-6694-4070-970c-a47f8aaf9e1b
  modified: 2026-11-21T14:06:22.969Z
---

Since 2026-11-21 the user wants Fling a Dummy run like sprints: Claude produces and merges continuously, may ask design questions in threads, but never asks for a per-task play test. Once several issues are merged and a play opinion is useful, Claude asks the user to play `main` and lists the changes since the last `review/<n>` tag (sprint 1 starts at `review/0` = fb1eb5d).

**Why:** per-task test requests kept interrupting the user and held the shared Studio lock while waiting.

**How to apply:** rules in project `CLAUDE.md` section « Sprints » (#80) and skill `delegation-fad`; every task report ends with « Pour la sprint review ». This overrides the global step 3 (« besoin de mon avis : attendre mon retour ») for this repo. Related: [[studio-single-instance-sequential-tasks]].
