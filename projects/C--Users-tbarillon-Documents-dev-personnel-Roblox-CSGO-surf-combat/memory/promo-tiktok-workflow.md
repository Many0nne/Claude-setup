---
name: promo-tiktok-workflow
description: "Vidéos TikTok du jeu : l'utilisateur tourne sur un autre PC, Claude fournit la liste des plans et monte, l'utilisateur publie"
metadata:
  node_type: memory
  type: project
  originSessionId: bc3fbd00-672b-4480-813f-e170441d4d8a
  modified: 2026-11-30T19:10:33.704Z
---

Promo TikTok décidée le 2026-11-16, avant la sortie publique du jeu (encore en bêta privée).

Répartition : l'utilisateur enregistre lui-même les rushes (OBS, sur un autre PC), d'après une liste de plans que Claude lui donne. Claude monte les vidéos (vertical 1080x1920, 15 à 45 s, texte à l'écran, sans voix off), puis rédige la légende et les hashtags. L'utilisateur publie lui-même et ajoute un son tendance dans l'appli. Contenu : ses clips de gameplay et des devlogs des nouveautés (PR mergées). Rythme : 1 à 2 vidéos par semaine.

**Why:** Claude ne joue pas assez bien pour filmer du gameplay crédible, et l'API de publication directe de TikTok exige un audit. L'option « brouillon via l'API » est mise de côté, à ajouter seulement si le transfert des fichiers vers le téléphone devient pénible.

Premier TikTok (29/11/2026) : rush `surf.mp4` (OBS 1080p30, 7 min 30) déposé à la racine du dépôt ; montage par `.promo/tiktok/build.py` (dossier ignoré par git, local à ce poste : segments, recadrage 9:16 centre + vitesse et kill feed incrustés, titres Oswald, carton « SURF COMBAT · SUR ROBLOX », option `--raw` sans lissage) et mesure des images perdues par `.promo/tiktok/frames.py`. Repérer les kills : entrées du kill feed surlignées en rouge, icône de saut = kill en l'air.

30/11/2026 : rush Game Bar rejeté (fichier « 60 i/s » à 27 i/s réels) ; rush OBS 60 i/s fluide mais en 720p, l'utilisateur a passé OBS en 1080p pour la suite. Essai « image entière » (16:9 au centre, fond flouté, titre au-dessus, nom en dessous, boutons Roblox effacés par delogo) : `.promo/tiktok/build3.py` → `surf-combat-tiktok-3-entier.mp4`, avis de l'utilisateur attendu face au recadrage plein écran. Kills repérés par `kills3.py` (entrées rouges du kill feed). Vérifier fréquence réelle (images distinctes) et résolution de tout nouveau rush avant de monter.

30/11/2026, TikTok 4 « vitrine de skins » : rush OBS 1080p60 OK ; `.promo/tiktok/build4.py` (caisses en vitrine puis un plan en jeu par skin, du commun au légendaire, recadrage 9:16 sur l'arme, nom + rareté en haut à gauche — accepté pour un showcase, `--stills` pour vérifier le cadrage). Identifier le skin équipé à l'œil (rendus `docs/skins/rendus/`), les libellés de l'écran ÉQUIPEMENT au survol trompent.

**How to apply:** ne pas automatiser la capture ni la publication. Fournir des listes de plans précises (un fichier par plan, nommé par vidéo), monter à partir des rushes déposés, et livrer un mp4 accompagné d'un texte de légende.
