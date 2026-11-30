---
name: rojo-verifier-connexion
description: "Connexion Studio/Rojo : se vérifier en TCP sur le port (pas en HTTP), avant de demander un Disconnect comme avant de réécrire un .rbxm"
metadata:
  node_type: memory
  type: feedback
  originSessionId: d4ff779b-eec1-4b43-a846-625d05a43ec7
  modified: 2026-11-15T15:15:54.341Z
---

Ne pas demander à l'utilisateur de faire Disconnect dans le plugin Rojo sans avoir vérifié qu'il est connecté :
`Get-NetTCPConnection -LocalPort <port> -State Established` (PowerShell). Aucune ligne = Studio pas connecté à ce
serveur, on peut réécrire le `.rbxm` directement.

Seul ce contrôle TCP fait foi. Le `.pid` de `worktrees/.run` est celui du `pwsh` parent : le tuer laisse `rojo.exe`
tourner, et une requête HTTP qui échoue (mauvais chemin, IPv6) ne prouve pas que le serveur est arrêté.

**Why:** l'utilisateur s'est agacé qu'on lui demande de se déconnecter alors que c'était déjà fait (05/11/2026). Le
15/11/2026 (#335), un export de viewmodel a été fait Studio encore connecté (pid du pwsh tué, contrôle HTTP trompeur) :
`PrimaryPart` perdus dans Studio, réparés par reconnexion avec patch de rattrapage.

**How to apply:** avant toute réécriture d'un `.rbxm` (règle « jamais pendant que Studio est connecté » du CLAUDE.md
du projet), lancer ce contrôle sur le port du worktree ; ne demander que s'il y a une connexion établie. Procédure
d'arrêt sans clic : `docs/assets.md`, section « Redéplier les UV d'un matériau ».
