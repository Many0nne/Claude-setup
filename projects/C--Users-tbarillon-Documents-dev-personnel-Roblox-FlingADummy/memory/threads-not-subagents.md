---
name: threads-not-subagents
description: "Favoriser les threads" = top-level T3 threads (t3_thread_launch/create_threads), not delegate_task children
metadata:
  type: feedback
---

When the user asks to "favoriser les threads" (or threads over sub-agents) for delegated tasks, launch **top-level T3 threads** with `t3_thread_launch` / `create_threads` (worktree strategy on the existing `worktrees/fad-<slug>/`), not `delegate_task`, which creates child sub-agents of the current thread.

**Why:** 2026-11-22, the user asked for threads to save session tokens (58 % left); I used `delegate_task`, and they pointed out that these are sub-agents, not threads. They let it go that time.

**How to apply:** for Fling a Dummy delegation, still create the worktree and the brief first (skill `delegation-fad`), then open a top-level thread on that worktree and register it with `-RegisterThread <threadId>`. Use `delegate_task` only when the user didn't express a preference.
