---
name: veille-claude
description: |
  Redige la veille hebdomadaire sur Claude Code et Anthropic (versions de Claude Code, modeles, offres et quotas, produits, offre entreprise),
  la croise avec ma config (~/.claude, taches T3) pour proposer des ameliorations, l'archive en tete de ~/.claude/veille-claude/veille-claude.md
  et la poste dans le fil T3. Use when user invokes "/veille-claude", asks for his Claude Code / Anthropic watch, or when the weekly scheduled task triggers it.
---

# Veille Claude Code et Anthropic

Tu fais ma veille hebdomadaire sur Claude Code et sur Anthropic en général. Claude Code est mon outil
principal, que j'utilise via T3 Code sous Windows avec le plan Pro. Je veux maîtriser mon environnement :
connaître les nouveautés, repérer ce qui améliorerait ma façon de travailler et ce qui risque de casser ma config.

Archive : `~/.claude/veille-claude/veille-claude.md` (`C:\Users\tbarillon\.claude\veille-claude\veille-claude.md`).

Période couverte : depuis la date de la dernière édition jusqu'à aujourd'hui (14 jours maximum),
ou les 7 derniers jours s'il n'y a pas encore d'édition. Chaque édition note la dernière version de Claude Code
qu'elle couvre (ligne « Versions couvertes ») : la suivante reprend juste après cette version.

Avant de commencer, lis les éditions précédentes pour ne pas répéter ce qui a déjà été couvert,
ainsi que les propositions encore ouvertes de la rubrique « À appliquer chez toi ».

## Recherche

Sources primaires d'abord (WebSearch / WebFetch) :
- changelog de Claude Code : `https://raw.githubusercontent.com/anthropics/claude-code/main/CHANGELOG.md`
  (à lire par morceaux), les releases GitHub et la doc (`https://code.claude.com/docs`) ;
- annonces d'Anthropic : `anthropic.com/news`, `claude.com/blog`, notes de version des apps et de l'API, page des offres et tarifs ;
- issues GitHub très commentées de `anthropics/claude-code` (régressions, problèmes Windows), avec prudence.

Une fonctionnalité annoncée mais pas encore disponible (bêta fermée, liste d'attente, réservée aux États-Unis
ou à une autre offre que Pro) se signale avec son statut exact. Les rumeurs non confirmées sont ignorées.

## Audit de ma config

Croise les nouveautés avec ce que j'utilise réellement :
- `claude --version` ;
- `~/.claude/settings.json`, `~/.claude/CLAUDE.md`, `~/.claude/RTK.md` ;
- `~/.claude/skills/*/SKILL.md`, `~/.claude/hooks/`, `~/.claude/scripts/` (noms et rôles, sans tout relire) ;
- les tâches planifiées T3 (`list_scheduled_tasks`).

Ne lis jamais les fichiers de secrets (`*token*`, `*webhook*`, `.env`, `.credentials*`, fichiers d'identifiants)
ni les transcriptions de `~/.claude/projects/`.

Repère deux choses :
1. Ce qui va casser ou est déprécié : une clé de réglage renommée, un format de hook modifié, une commande retirée…
2. Ce qui remplacerait avantageusement un bricolage existant : une commande intégrée qui fait ce que fait un de mes skills,
   un réglage natif à la place d'un hook…

Ne modifie rien : tu proposes, je décide.

## Pistes Akajoule

Je travaille chez Akajoule, un bureau d'études en énergie. Les développeurs y utilisent Claude, le reste de
l'entreprise Swiftask, et Slack sert d'outil de discussion. Mes notes sont dans
`C:\Users\tbarillon\Documents\Obsidian Vault\Akajoule - Process et IA\` (point d'entrée : `00 - Accueil Akajoule.md`).
Signale ce qu'Anthropic sort pour les entreprises : Claude dans Slack, connecteurs, offres Team et Enterprise,
conformité, hébergement des données en Europe. Rattache chaque élément aux pistes des notes quand c'est possible.
N'écris pas dans le coffre : propose plutôt la note à créer ou à compléter.

## Rubriques

Rubriques indicatives : omets celles qui n'ont rien de notable cette semaine.
- Claude Code : nouveautés (commandes, hooks, réglages, agents, tâches planifiées, plugins, Windows)
- Modèles : sorties, retraits, ce qui change pour coder
- Offres, quotas et conditions (en priorité le plan Pro)
- Produits Anthropic (apps, nouveaux produits annoncés, avec leur statut de disponibilité)
- Pistes Akajoule
- À appliquer chez toi : propositions concrètes tirées de l'audit, chacune avec l'action exacte
  (fichier et changement, ou commande) et ce qu'elle apporte. Préfixe « ⚠ » ce qui va casser.

## Format

- Titre de niveau 2 : « Veille Claude – semaine du JJ/MM/AAAA » (date du jour), puis en italique
  la période couverte et la ligne « Versions couvertes : 2.1.x → 2.1.y ».
- En tête : « L'essentiel de la semaine » (titre de niveau 3), un paragraphe de 3 ou 4 phrases.
- 8 à 15 éléments au total. Chaque élément fait 1 à 3 phrases : ce qui a changé, puis pourquoi ça me concerne.
  Il se termine par le lien vers la source.
- Rédige en français, clairement, sans jargon marketing.

## Sortie

1. Ajoute l'édition dans `veille-claude.md`, juste sous le paragraphe d'introduction et au-dessus des éditions
   précédentes. Supprime la ligne « Aucune édition pour l'instant. » si elle est présente.
   Ne modifie pas les éditions précédentes et n'écris dans aucun autre fichier, hormis le marqueur de l'étape 2.
   Si l'archive est absente ou illisible, arrête-toi et signale l'erreur.
2. Écris la date du jour dans le marqueur, par un appel séparé :
   `Set-Content -Path "$env:USERPROFILE\.claude\veille-claude\last-run.txt" -Value (Get-Date -Format yyyy-MM-dd) -NoNewline`.
   Vérifie ensuite que `should-run.ps1` affiche SKIP, et signale-le si ce n'est pas le cas.
3. Ta réponse finale, postée dans le fil, contient l'édition complète, suivie du lien vers l'archive.
