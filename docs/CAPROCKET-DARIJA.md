# CapRocket + Concat — idées à reprendre pour la darija

[CapRocket](https://github.com/medhachim/CapRocket) (MIT, Electron +
React + FFmpeg) est un autre éditeur vidéo open-source style CapCut.
Ce document liste ce qu'il apporte en plus, et comment l'utiliser
à côté de Concat dans un workflow darija marocain. Aucun code de
CapRocket n'est copié ici : ce sont des idées de fonctionnalités,
avec attribution à leur auteur medhachim.

## Ce que CapRocket a en plus

- **Captions automatiques hors-ligne avec Whisper, arabe et darija
  inclus** — le point le plus important pour les vidéos marocaines.
- Bibliothèques musique, effets sonores et stock intégrées.
- Effets et transitions animés GPU (WebGL2), même image dans
  l'aperçu et dans l'export.
- Chroma key (fond vert) avec pipette, feather et spill removal,
  plus suppression de fond automatique par IA en local.
- Masques : split, filmstrip, cercle, rectangle, étoiles, cœur, texte.
- Keyframes et courbes de vitesse sur presque toutes les propriétés.
- Stabilisation et auto-color en un clic.
- Text-to-speech gratuit en local, ou ElevenLabs avec sa propre clé.
- Assistant IA d'édition (RocketPilot) avec sa propre clé API.
- Export 4K, H.265 et audio seul, sans watermark.
- Fichiers projet `.caprocket` ouvrables par double-clic.

## Workflow combiné recommandé

1. **Concat** pour le montage principal : édition par transcription,
   timeline précise, export 9:16, MCP pour les agents IA.
2. **CapRocket** pour les captions darija Whisper, la musique/SFX
   et les transitions GPU quand un effet précis est nécessaire.
3. Garder une seule voix-off et un seul style de captions sur
   toute la série, quel que soit l'outil utilisé par vidéo.
4. Exporter un master depuis chaque outil, puis la version finale
   compressée pour Reels / TikTok / Shorts.

## Installation sûre (Windows)

- Télécharger uniquement depuis les Releases officielles :
  `github.com/medhachim/CapRocket/releases`
- CapRocket 2.4.0 : `CapRocket-Setup-2.4.0.exe`, 162 992 922 octets,
  SHA256 `ef056d14e774981ad5b160a513adfb62b7912a2cb5c4b35e205b2b4f052d9270`
- L'installateur n'est pas signé : SmartScreen peut afficher
  « Windows protected your PC ». Vérifier le SHA256 et scanner
  avec Microsoft Defender avant de décider d'installer.
- Garder une seule copie, supprimer les doublons `(1)`, `(2)`.

Voir aussi `docs/GUIDE-DARIJA-MAROC.md` et
`tools/windows-securite/` dans ce fork.
