---
name: swiftask-mcp
description: "Swiftask et le MCP de l'index — choix de Swiftask web (exposition en attente DSI) ; proposer la voie simple d'abord"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 7274626d-32d6-464c-9f11-c67723159250
  modified: 2026-12-01T12:00:40.951Z
---

Swiftask web appelle les serveurs MCP depuis le cloud de Swiftask. Swiftask Code (installé sur le poste) marche en interne, mais les collaborateurs n'ont que la version web, avec un compte d'entreprise partagé. Le 01/12/2026, l'utilisateur a choisi de rester sur Swiftask web : `python -m recherche --mcp-seul` (jeton Bearer, PR #27) est prêt, et l'exposition sur internet attend le feu vert de la DSI (dossier dans docs/besoin.md §15.6).

**Why:** l'utilisateur m'a reproché de lui avoir d'abord présenté l'exposition sur internet, la DSI et OAuth, au lieu de lui dire simplement « installe la version locale ».

**How to apply:** quand il demande « je fais quoi ? », ouvrir sur la solution la plus simple qui respecte ses contraintes, puis seulement les alternatives lourdes. Voir [[poc-indexation-reseau]].
