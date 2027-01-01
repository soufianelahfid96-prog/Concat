# Concat — Guide Darija Maroc 🇲🇦

Guide pratique pour monter des vidéos publicitaires en darija marocaine
avec Concat : Reels, TikTok et Shorts 9:16, captions mot à mot,
voix-off propre et export prêt à publier.

## 1. Installer en sécurité (Windows)

- Télécharge Concat uniquement depuis le repo officiel
  `github.com/jub0t/Concat` (onglet Releases).
- L'installateur Windows n'est pas encore signé : SmartScreen peut
  afficher « Unknown publisher ». Ce message ne prouve ni un virus,
  ni que le fichier est propre.
- Avant de décider : compare le SHA256 de ton fichier avec celui
  publié dans la Release, et lance un scan Microsoft Defender.
- Garde une seule copie de l'installateur. Supprime les doublons
  `(1)`, `(2)` et toute archive Concat venue d'un autre site.

## 2. Projet vertical 9:16 (Reels / TikTok / Shorts)

1. Nouveau projet en **1080×1920, 30 fps**.
2. Importe la voix-off d'abord, puis les visuels scène par scène.
3. Garde les zones sûres : rien d'important dans les 250 premiers
   pixels en haut ni dans les 350 derniers en bas (interface des apps).
4. Une idée par scène, 3 à 5 secondes par scène.

## 3. Captions darija mot à mot

- Génère les captions automatiques, puis corrige chaque ligne :
  la darija mélange arabe, français et chiffres, la correction
  manuelle est indispensable.
- Style recommandé : texte blanc gras, contour noir, mot actif
  en couleur (orange ou or), 3 à 5 mots par ligne maximum.
- Vérifie que l'arabe reste connecté et lisible dans l'aperçu
  avant l'export, jamais après.

## 4. Voix-off

- Une seule voix pour toute la série de vidéos : la cohérence
  crée la reconnaissance de marque.
- Normalise le niveau audio autour de **-14 LUFS** pour les
  plateformes sociales.
- Coupe les silences longs et les hésitations dans la transcription :
  supprimer les mots supprime le passage vidéo correspondant.

## 5. Export prêt à publier

| Destination | Format | Réglages |
|---|---|---|
| Reels / TikTok / Shorts | 1080×1920 | H.264, 30 fps |
| YouTube | 1920×1080 | H.264 ou HEVC, jusqu'à 4K |
| Archive master | Résolution source | Qualité maximale |

- Exporte toujours un master avant la version compressée.
- Nomme les fichiers clairement : `marque-secteur-version.mp4`.

## 6. Checklist avant publication

- [ ] Captions relues mot à mot, arabe connecté
- [ ] Logo net, non déformé, dans la zone sûre
- [ ] CTA clair en fin de vidéo (site, formulaire, WhatsApp)
- [ ] Audio à -14 LUFS, sans saturation
- [ ] Aucun prix, numéro ou promesse inventés à l'écran
- [ ] Aperçu vérifié image par image avant l'export final

---

*Guide ajouté sur le fork de Soufiane Lahfid pour son workflow
vidéo darija au Maroc. Concat reste le projet open-source de
jub0t/Concat, sous licence AGPL.*
