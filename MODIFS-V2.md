# Green Master V2 : ce qui change

Base : dépôt emmanuelpetit-commits/green-master, commit 9060e3d. Dossier prêt à remplacer le contenu du dépôt.

## Fichiers modifiés
- index.html (jeu, styles, interface, modèles 3D)
- sw.js (cache passé en v60, nouvelle liste de fichiers)
- assets/icons/lr-intersection.svg, lr-nid-de-poule.svg, lr-route-deformee.svg (fond gris d'export et ombre retirés)

## Fichiers officiels ajoutés (copiés depuis NEW BRANDING, non modifiés)
- assets/brand/gm/illu-accident.svg = Illustrations/SVG/Avec moto/illu5.svg (écran Alerte accident)
- assets/brand/gm/illu-liberto-moto.svg = illustration_liberto_moto.svg (accueil)
- assets/brand/gm/illu-virage.svg = illu4.svg (tutoriel)
- assets/brand/icons/off-travaux.png, off-voiture.png, off-pluie.png = icônes de la planche Product Icons/icones.svg

## Modèles 3D refaits dans le code, d'après la charte (à valider)
Tous sont construits dans index.html (section « modèles 3D à la charte ») : formes rondes et gonflées, aplats, contour Anthracite épais.
- Moto : carénage à la couleur du pilote, jantes, fourche et bras oscillant Ambre, mécanique grise #606060, bulle blanche, phare Ambre (couleurs de la moto officielle)
- Liberto : visière ramenée à 45 % de la hauteur du casque, visage « sourire » aux tracés officiels, gants et chaussures agrandis aux proportions de la charte
- 9 voitures, cône de chantier, 12 éléments de décor (sapins, arbres, buisson, palmiers, panneau, rochers), animal

## Direction artistique : celle du brandbook
Relevée dans le brandbook (pages d'applications) et dans les 20 illustrations officielles, puis appliquée à tous les écrans.
- Un aplat de couleur vive plein écran, une carte arrondie d'une autre couleur posée dessus, sans contour ni ombre : accueil Ambre sur Majorelle, résultat Rose sur Bordeaux, alerte accident en carte Rose, tutoriel Blanc lunaire sur Rose, roue sur Azur, classement en direct sur Bordeaux
- Titres Spline Sans Bold Anthracite en grand, petits labels Spline Sans Mono en capitales, texte Arimo
- Un seul bouton principal par écran : pilule Anthracite. Rouge feu réservé à l'alerte (bouton « J'ai besoin d'aide », carte Copilote)
- Affichage en course en tuiles pleines : motards protégés (Rose), chrono et distance (Anthracite, barre Ambre), points (Ambre), vitesse (Azur), cartes Copilote (Rouge feu), info (Azur), communauté (Ambre)
- Décor aux nuanciers officiels : ciel Azur 200, collines Prasin 300 et 400, feuillages Prasin 600 et 700, troncs Bordeaux, vibreurs Rouge feu
- Ton de la marque : « La route est imprévisible. Toi, non. » (adapté de la phrase du brandbook, à valider), « Ne teste pas ta combi sur le bitume, active Liberty Rider. » (phrase du brandbook)

## Fichiers retirés
- assets/brand/gm/flooz.png (corrompu), remplacé partout par flooz-official.svg
- assets/brand/gm/ambulance.svg et illu-pilote.svg : l'alerte accident et l'accueil n'utilisent plus que des illustrations officielles
- assets/models-bundle.js et assets/models/ (moto Poly by Google, voitures et décor Kenney) : plus utilisés

## Inchangé
- Badges or, argent, bronze : ce sont ceux de Green Master, d'origine.

## À régler avant un stand
- CONFIG.adminCode dans index.html : code du menu développement (« GM2026 » par défaut). Le menu s'ouvre par 5 clics rapides sur le logo, puis le code.
- Onglet Config du Google Sheet : cadeau1 à cadeau8, lien du règlement, contact RGPD, QR code.

## Barème
Danger signalé ou confirmé +50 · passage prudent sous 45 km/h +30 · Flooz +5 · zéro chute +100 · chute -50 · faux signalement -10.
Le chrono ne rapporte plus rien, il départage les égalités.

## Tester sans rien enregistrer
Menu développement > « Lancer une partie démo » ou « Aller à la fin de la course ».
Une partie lancée avec un prénom par le bouton GO s'inscrit au vrai classement.
