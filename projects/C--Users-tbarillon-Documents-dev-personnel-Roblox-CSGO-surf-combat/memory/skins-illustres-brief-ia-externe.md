---
name: skins-illustres-brief-ia-externe
description: "skins illustrés (exceptionnels, légendaires) : je fournis gabarit + brief, l'utilisateur rapporte l'illustration d'une autre IA ; brief = technique d'artisan, pas de néon"
metadata:
  node_type: memory
  type: feedback
  originSessionId: aa1d647e-bada-41c9-97ef-d9252782775d
  modified: 2026-11-30T11:32:23.253Z
---

Pour un skin illustré (un sujet, une scène, style Hyper Beast / Neo-Noir / Medusa), ne pas dessiner en code ni passer
par l'IA de Studio : écrire un brief (style, sujet, composition, palette, ce qu'il faut éviter) et générer le gabarit de
l'arme (`assets/awp/skins/gabarit.py`), puis attendre que l'utilisateur rapporte l'illustration faite par une autre IA ;
l'intégrer ensuite (`illustration.py`, cf. `docs/assets.md`).

**Why:** VELOURS (#492, 17/11/2026) : Bézier écrites à la main = clip-art ; `generate_texture` de Studio = flou, sans
contrôle de composition. L'illustration d'une IA externe sur le gabarit marche. Mais VELOURS (affiche néon, hibou,
lune, sapins) a ensuite été rejeté comme « AI slop » (néon, détail uniforme, sujet cliché) et remplacé par MARQUETERIE
(#508) : un brief qui impose une vraie technique d'artisan (marqueterie École de Nancy : palette fermée de bois, aplats,
moitié de surface vide, pas de lueur ni dégradé) a donné un rendu validé.

**How to apply:** proposer le thème en partant d'une technique d'artisan réelle et de ses contraintes, jamais « style
skin CS néon ». Brief sans vocabulaire d'arme (décrire « un panneau irrégulier à deux ouvertures ») ni mot ambigu
(« ebony » a fait refuser le prompt) ; ne joindre que `gabarit_masque.png`. Superposer le contour du gabarit sur
l'image recalée avant tout : le modèle redessine la silhouette, et un aller-retour de correction avec lui règle un sujet
coupé. Communs et rares peuvent aussi passer par un brief (#631 : ARDOISE, DAMASSÉ, DOMINO validés).

**Haute rareté = un dessin qui prend toute l'arme (30/11/2026, PIETRA DURA rejeté) :** « tu segmentes » (un élément sur
l'avant de la crosse, un sur le garde-main, un sur l'arrière, fond vide entre). Pour un exceptionnel ou un légendaire,
viser une composition continue qui couvre tout le panneau, façon Hyper Beast / Medusa ; ne plus imposer « la moitié de
la surface vide » (règle héritée de MARQUETERIE, à l'origine de la segmentation). Un fond noir ne ressort pas arme en
main : fond clair ou couleurs vives qui remplissent.

**Maquette complète à l'IA externe, pas de prolongement par le code (30/11/2026, IREZUMI) :** un dessin limité au flanc
fait « sticker » ; des vagues de l'image répétées en miroir par le code sur dessus/lunette = « kaléidoscope », sans lien
avec le flanc, « vraiment moche ». Désormais fournir les gabarits complets (`assets/awp/skins/gabarit_complet.py` :
flanc + dessus/dessous dépliés en bande grise, lunette déroulée, chargeur) pour que l'IA peigne tout d'un seul dessin. Dans le brief, préciser que
le motif principal reste entier sur la face (noire) et que la bande dépliée (dessus/dessous) ne reçoit que du
secondaire : IREZUMI validé (30/11) mais tête et pivoine débordaient dessus, coupées vues de profil.
