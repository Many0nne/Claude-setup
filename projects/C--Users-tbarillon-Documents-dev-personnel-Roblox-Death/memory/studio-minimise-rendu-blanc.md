---
name: studio-minimise-rendu-blanc
description: Roblox Studio réduit en icône rend la 3D en blanc dans screen_capture (Edit comme Play) ; le restaurer sans focus
metadata:
  node_type: memory
  type: reference
  originSessionId: e59f6ea2-bb5b-4f51-896b-a398ca74e3e8
  modified: 2026-12-02T13:37:35.303Z
---

Sur ce poste, quand la fenêtre Roblox Studio est réduite en icône, `screen_capture` du MCP Studio rend toute la 3D en
blanc (seule l'interface s'affiche), en mode Edit comme en Play. Rien à voir avec le code (constaté le 2026-12-02,
#142 itération 4, après plusieurs fausses pistes : brouillard, profondeur de champ, Atmosphere).

**How to apply:** si une capture sort blanche, vérifier d'abord la fenêtre (PowerShell, `IsIconic` sur
`(Get-Process RobloxStudioBeta).MainWindowHandle`) et la restaurer sans lui donner le focus :
`ShowWindow(handle, 4)` (SW_SHOWNOACTIVATE, via `Add-Type` user32). Le rendu revient aussitôt.
