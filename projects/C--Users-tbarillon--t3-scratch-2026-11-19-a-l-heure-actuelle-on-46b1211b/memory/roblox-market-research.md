---
name: roblox-market-research
description: "Étude de marché Roblox de l'utilisateur pour choisir son prochain jeu (petit budget, pas de pub) ; outils collect.py/analyze.py dans le scratch"
metadata:
  node_type: memory
  type: project
  originSessionId: 23ba45a0-23e3-4019-8c5e-8b4cd131513d
  modified: 2026-11-19T12:59:16.800Z
---

L'équipe de l'utilisateur fait un jeu autour du Source SDK et veut en lancer un nouveau sur **Roblox uniquement**, sans budget pub. Étude de marché démarrée le 2026-11-19.

Outils dans `C:\Users\tbarillon\.t3\scratch\2026-11-19-a-l-heure-actuelle-on-46b1211b\roblox-market\` : `collect.py` (classements Discover → `data/roblox.db`, `--creators-only` pour reprendre), `analyze.py` (rapport HTML + CSV dans `reports/`), `families.py` (familles de concepts dans les titres).

**Why:** premier relevé de 866 jeux ; les API créateurs de Roblox limitent le débit (~7 s/créateur au premier passage, ensuite rafraîchi chaque semaine).
Toutes les analyses vont dans Obsidian (demande du 2026-11-19) : coffre `C:\Users\tbarillon\Documents\Obsidian Vault`, dossier `Jeu Roblox/` (00 - Accueil Roblox, La recette, 01 - Méthode, 02 - Relevés générés par `analyze.py --obsidian`, 03 - Niches, 04 - Jeux disséqués + fichiers .base). Le coffre a déjà un dossier `Recherche de projet` (autre sujet) : noms de notes uniques pour éviter les liens ambigus.
**How to apply:** relancer `collect.py` (pas un nouveau script) ; la tâche planifiée quotidienne n'était pas encore validée par l'utilisateur à cette date. Premier signal fort : physique/ragdoll (cf. compétence Source SDK de l'équipe).
