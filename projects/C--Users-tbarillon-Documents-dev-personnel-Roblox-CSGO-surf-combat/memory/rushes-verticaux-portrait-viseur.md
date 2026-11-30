---
name: rushes-verticaux-portrait-viseur
description: "TikTok depuis une partie F8 rejouée : écran passé en portrait pendant le tournage, HUD réduit au viseur (MatchReplayHud = aim)"
metadata:
  node_type: memory
  type: feedback
  originSessionId: f14cbe3e-137f-461c-ba70-b349f55ba307
  modified: 2026-11-29T17:22:32.923Z
---

Le 29/11/2026, l'utilisateur a abandonné le rush OBS (rendu jugé mauvais sur TikTok) au profit d'une partie enregistrée au F8 et rejouée dans Studio. Pour le tournage, il a choisi deux options : l'écran passé en portrait (orientation Windows, script `worktrees/.briefs/matchrec-analyse/orient.py portrait|paysage`, à remettre en paysage ensuite) et le **viseur seul** à l'écran (`MatchReplayHud` = "aim"), sans vitesse ni kill feed.

**Why:** en paysage, le recadrage 9:16 du viewport ne garde que 382x678 pixels, plus flou que le rush OBS ; en portrait, le HUD conçu pour le paysage se chevauche.

**How to apply:** rushes TikTok = partie F8 + rejeu POV, écran en portrait, HUD « aim », vitesse 0,15, montage par `.promo/tiktok/build2.py` (recadrage centré sur le viseur, pas de titre, carton final). Lié à [[promo-tiktok-workflow]], [[tiktok-pas-d-incrustation-hud]], [[rushes-vue-joueur-pas-3e-personne]].
