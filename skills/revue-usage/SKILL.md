---
name: revue-usage
description: |
  Revue hebdomadaire de mon usage de Claude Code : lance /insights, analyse le rapport (frictions, blocages, recommandations),
  le croise avec ma config (~/.claude) et propose un plan d'action pour ameliorer mon workflow. Archive l'edition en tete de
  ~/.claude/revue-usage/revue-usage.md et la poste dans le fil T3. Use when user invokes "/revue-usage", asks for his usage review /
  insights analysis, or when the weekly scheduled task triggers it.
---

# Revue d'usage de Claude Code

Tu analyses comment j'utilise Claude Code (via T3 Code, Windows, plan Pro) pour proposer un plan d'action qui
améliore mon workflow : ce qui m'a fait perdre du temps, ce qui a bloqué, ce qui se répète, ce qui marche bien.

Archive : `C:\Users\tbarillon\.claude\revue-usage\revue-usage.md`.
Avant de commencer, lis les éditions précédentes : ne répète pas ce qui est déjà traité, et fais le point sur
les propositions encore ouvertes de leur rubrique « Plan d'action » (appliquées ? toujours pertinentes ?).

## Génération du rapport

1. Lance `claude -p "/insights"` (PowerShell, délai long : compte plusieurs minutes). Il écrit
   `~/.claude/usage-data/report-<date>.html` et met à jour `report.html`. Si la commande échoue ou ne produit pas de
   rapport daté du jour, arrête-toi et signale l'erreur, sans inventer d'analyse.
2. Lis `~/.claude/usage-data/report.html` (le texte compte, pas le style). Les métadonnées de `session-meta/` et
   `facets/` du même dossier peuvent préciser un point, mais ne lis jamais les transcriptions de `~/.claude/projects/`.

## Audit de config

Croise le rapport avec `~/.claude/CLAUDE.md`, `RTK.md`, `settings.json`, `skills/*/SKILL.md` (noms et rôles),
`hooks/`, `scripts/`. Pour chaque friction récurrente, cherche pourquoi la config actuelle ne l'évite pas :
règle absente ou ambiguë, permission manquante (prompts répétés), hook ou skill à créer, commande à ajouter à la
liste d'exclusion RTK, etc. Ne lis pas les fichiers de secrets (`*token*`, `*webhook*`, `.env`, `.credentials*`).

Ne modifie rien dans ma config : tu proposes, je décide.

## Format

- Titre de niveau 2 : « Revue d'usage – semaine du JJ/MM/AAAA » (date du jour), puis en italique la période couverte
  par le rapport.
- « L'essentiel » (niveau 3) : 3 ou 4 phrases.
- « Chiffres clés » : sessions, messages, durée, projets principaux, tels que donnés par le rapport.
- « Ce qui marche » : 2 à 4 points à garder.
- « Frictions et blocages » : les plus coûteuses d'abord, chacune avec sa cause probable.
- « Suivi des propositions précédentes » : omis s'il n'y a pas d'édition antérieure.
- « Plan d'action » : 5 à 10 propositions classées par gain/effort. Chacune donne l'action exacte (fichier et changement,
  ou commande, ou skill à créer), ce qu'elle évite, et son coût (faible / moyen / élevé). Numérote-les pour que je
  puisse répondre « fais 1, 3 et 4 ».
- Français, clair, sans jargon marketing. Chaque proposition sort du rapport ou de la config : pas de conseil générique.

## Sortie

1. Ajoute l'édition dans `revue-usage.md`, juste sous le paragraphe d'introduction et au-dessus des éditions
   précédentes. Supprime la ligne « Aucune édition pour l'instant. » si elle est présente. Ne modifie pas les éditions
   précédentes et n'écris dans aucun autre fichier, hormis le marqueur de l'étape 2. Archive absente : arrête-toi et signale-le.
2. Écris la date du jour dans le marqueur, par un appel séparé :
   `Set-Content -Path "$env:USERPROFILE\.claude\revue-usage\last-run.txt" -Value (Get-Date -Format yyyy-MM-dd) -NoNewline`.
   Vérifie ensuite que `should-run.ps1` affiche SKIP, et signale-le si ce n'est pas le cas.
3. Ta réponse finale, postée dans le fil, contient l'édition complète, suivie du lien vers l'archive.
