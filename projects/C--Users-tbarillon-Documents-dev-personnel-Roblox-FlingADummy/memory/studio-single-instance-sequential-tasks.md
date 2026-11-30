---
name: studio-single-instance-sequential-tasks
description: "Fling a Dummy parallel tasks share one Studio place — lock (#17) and autoconnect (#20) merged; max 2 Studio tasks at once"
metadata:
  node_type: memory
  type: project
  originSessionId: e88c9b12-434c-4327-aa58-bf28de47afb9
  modified: 2026-11-21T17:17:22.738Z
---

There is one Studio place (placeId 88580736516669) for Fling a Dummy. The user allows parallel task threads (2026-11-20) and on 2026-11-20 evening told Claude to launch whatever it judges useful ("je te laisse faire"). Lock (#17) and plugin autoconnect (#20) are merged. The machine-wide CSGO autoconnect plugin once pulled CSGO code into the FAD place (2026-11-20, port 34880). Blender GUI session: one task at a time. The cleanup task's `gh` problem (#35) was fixed on 2026-11-20 evening by reinstalling it (`scripts/install-cleanup-task.ps1` from a profile session, so it pins `~\bin\gh.exe`); reinstall again whenever gh changes.

**Why:** Studio verification is part of every task's definition of done; two threads connecting the same window corrupt each other's tests.

**How to apply:** Studio actions only under `scripts/fad-worktree.ps1 <branch> -AcquireStudio`; delegation rules in skill `delegation-fad` (max 2 Studio tasks). Feedback batch of 2026-11-20 split into lots: A = #30 + #32 (merged), B = #29 (+#26, #18) + #34 + #40 sans-studio (launched 2026-11-20 ~19:50), C = #31, then #13 (merged). 2026-11-20 night lot: #52 (+ lost-dummy bug of #54) and #53 (studio), #43 (sans-studio) launched; next: #54 after #52, then #33, #14, #15. 2026-11-21 afternoon (sprint 1): #33, #67, #80 merged; launched #14+#68 (`feature/14-boutique-mannequins`, slot 4) and #79 (`fix/79-pieges-cales`, slot 5), both studio; next #15 then #61; sprint review once #14 and #79 are merged. Sprint review 1 done 2026-11-21 (tag review/1 = cb27c31, issues #88-#95). Sprint 2 lot launched: #91+#61+#92 base progression (slot 1, studio), #88+#90+#85 camera/glass/ring (slot 2, studio), #94 phase 1 long progression (slot 3, sans-studio). All three merged (PR #102, #99, #103). Then launched #96+#89 generated models/icons (slot 1) and #45+#87+#62 UI grid/popups (slot 2), both studio. Next: #93 z-fighting + #95 wipe tool (before review 2, user wants a fresh account), #15 economy, #97 6 km track + rebirth, #98 ring rate. Related: [[follow-reference-games-closely]].
