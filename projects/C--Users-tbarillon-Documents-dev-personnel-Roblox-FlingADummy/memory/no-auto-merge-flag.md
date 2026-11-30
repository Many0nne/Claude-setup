---
name: no-auto-merge-flag
description: "In FlingADummy, `gh pr merge --auto` merges immediately (no required checks): wait for CI first"
metadata:
  node_type: memory
  type: feedback
  originSessionId: d79968cc-b0e5-4f03-b054-a3101874f89c
  modified: 2026-11-24T09:43:17.921Z
---

`Many0nne/FlingADummy` has no required status checks, so `gh pr merge --auto` (or `pull_request_merge auto:true`) merges at once, before CI finishes. Happened on PR #232 (2026-11-24): merged while CI was pending (CI turned out green).

**Why:** the project rule is "CI verte, puis merge ; CI rouge : ne pas merger".
**How to apply:** wait for checks first (`gh run watch <id> --exit-status` or `gh pr checks <n> --watch` in one call), then `gh pr merge <n> --merge --delete-branch` without `--auto`. Related: [[sprint-mode-no-tester-wait]].
