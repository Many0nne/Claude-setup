---
name: sprint-mode-no-tester-wait
description: "Since 2026-11-21 the project runs in sprints — verify in Studio yourself, release the lock, merge on green CI, no in-game feedback request"
metadata:
  node_type: memory
  type: project
  originSessionId: b6634d8d-1cfc-4b0e-888b-25e61ea54196
  modified: 2026-11-21T14:05:12.792Z
---

From 2026-11-21 (message relayed by the coordinating T3 thread), Fling a Dummy works in sprints: do not ask the user to playtest or give in-game feedback, and never hold the Studio lock waiting for them. Verify yourself in Studio (MCP, measurements, captures), release Studio, merge as soon as CI is green. A real design question may still be asked in the thread without blocking the rest. Each task report ends with a « Pour la sprint review » section (what changes for the player, how to see it, what to observe, 3–5 lines).

**Why:** the user batches all feedback into a sprint review instead of per-task tests.
**How to apply:** overrides the "étape 3 / attendre le retour" of the repo CLAUDE.md workflow and older briefs; see [[studio-single-instance-sequential-tasks]].
