---
name: vm-indexation
description: VM dédiée au POC (STN-SRV-APP-02, Windows 11), accès VPN/RDP, indexation sous le compte AD de l'utilisateur
metadata:
  type: project
---

Depuis le 2026-11-27, une VM dédiée est disponible : **STN-SRV-APP-02**, en réalité **Windows Server 2022 Standard** (VM Hyper-V), mesuré le 2026-11-27 : 2 vCPU, 8 Go RAM, C: 32 Go libres sur 79 (les autres lettres O/P/S/X/Y/Z sont des lecteurs réseau), accès Internet, partages accessibles. Virtualisation imbriquée NON activée (constaté le 2026-11-27, Docker Desktop ne démarre pas) : Docker Desktop non pris en charge sur Server de toute façon : choix recommandé = OpenSearch et Tika en Java natif Windows (services). Demande de ressources à l'admin : 4 vCPU, 16 Go, disque de données 100 Go. Accès distant de l'utilisateur via VPN + RDP. Claude Code et T3 ne sont pas installés dessus : pilotage prévu en SSH depuis le poste, code déployé par git clone/pull.

- Les comptes locaux de la VM n'ont pas accès aux partages : l'indexation tourne avec les droits AD de l'utilisateur, donc liste d'exclusion (repli prévu) ; la gestion des droits par utilisateur viendra plus tard.
- SSH par clé = pas d'identifiants réseau sous Windows ; lire les partages demande une session à mot de passe ou une tâche planifiée sous le compte AD.
- LLM possible sur cette VM plus tard, mais hors objectif pour l'instant.

**Why:** passage du POC du poste de l'utilisateur à une VM sur site (plus de lenteur VPN).
**How to apply:** plan de mise en place : état des lieux → SSH → prérequis (Docker Desktop) → déploiement → inventaire complet → revue des exclusions → indexation par paliers → page en service → synchro de nuit. Voir [[poc-indexation-reseau]].

- 2026-11-27 (fin de journée) : SSH par clé vers la VM coupé juste après l échange de clés (sshd ne journalise rien, cause réseau probable, non tranchée). Mise en place suspendue : ressources de la VM sans doute plafonnées. Alternatives étudiées : PC fixe Windows 10 (i7-7700K 4c/8t, 32 Go, Quadro K420, 184 Go libres) ou achat d un mini PC. Décision en attente.
