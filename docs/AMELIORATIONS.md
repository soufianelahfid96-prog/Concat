# Améliorations Concat + outils CapRocket (application unique)

Fork de jub0t/Concat, amélioré pour le montage Darija / Maroc.
Une seule application : Concat comme base, avec les outils type CapRocket
implémentés nativement (aucun code CapRocket copié).

## 1. Captions Darija marocaine
- `src/crates/concat-speech/src/transcribe.rs`
- La liste des langues affiche « العربية / الدارجة المغربية ».
- Les codes `ary`, `ar-MA` et `darija` sont entendus comme arabe par Whisper.

## 2. Transitions type CapCut / CapRocket
- `src/crates/concat-effects/packages/concat.bounce-transition/`
- `src/crates/concat-effects/packages/concat.stretch-transition/`
- `src/crates/concat-effects/packages/concat.roll-transition/`
- Alias de recherche : `caprocket`, `capcut`.

## 3. Musique et SFX libres de droits
- `tools/musique-sfx/generer-sfx.py` génère 12 sons WAV synthétisés
  (whoosh, impact, bass hit, riser, pop, ding, notification, click,
  musique énergie 120 BPM, musique douce, swoosh).
- Dans Concat : page Audio > Import, ils restent dans la bibliothèque.

## 4. Pack propre et sûr Windows
- `tools/windows-securite/` : vérification SHA256/signature de
  l'installateur, nettoyage des doublons vers la Corbeille (OUI requis).

## 5. Guides
- `docs/GUIDE-DARIJA-MAROC.md` : workflow 9:16, captions mot à mot,
  voix off -14 LUFS, export Reels/TikTok, installation sûre.
- `docs/CAPROCKET-DARIJA.md` : fonctions CapRocket et workflow combiné.

## Build .exe
GitHub Actions > Build app > Run workflow sur `main`.
L'installateur produit n'est pas signé : SmartScreen peut avertir.
