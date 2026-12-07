# Green Master — retour de passation (7 décembre 2026)

Réponse à `GREEN-MASTER-PASSATION.md` (livraison de Fabien Thang du 2 décembre 2026). Ce fichier est écrit pour être donné tel quel au Claude de Fabien : la partie 1 dit ce qui a été fait, la partie 2 liste les choix pris sans Fabien (à valider ou corriger), la partie 3 pose les questions ouvertes, numérotées, avec pour chacune ce qu'il faut fournir ou décider.

Le jeu avec la V2 et les dessins 2D est en ligne :

- site : https://emmanuelpetit-commits.github.io/green-master/ (service worker `green-master-v61`)
- artefact claude.ai : https://claude.ai/artifact/53QA8UGHZfvTdEmaBknUn4
- dépôt : https://github.com/emmanuelpetit-commits/green-master, branche `main`, commits « V2 Fabien » (fd5f072) et « Sprites 2D » (3636584)

## 1. Ce qui a été fait

### 1.1 V2 (§ 2 de la passation)

- La V2 du dossier `v2/` a été appliquée sur le commit 9060e3d, fichier par fichier selon `MODIFS-V2.md` (copié à la racine du dépôt). `apps-script/`, `.gitignore` et `CREDITS.md` du dépôt sont conservés ; une section « V2 de Fabien Thang » puis une section « Sprites 2D de Fabien Thang » ont été ajoutées à `CREDITS.md`.
- `assets/vendor/addons/` (GLTFLoader) est gardé dans le dépôt pour `liberto-lab.html`, mais retiré de la liste `sw.js` : le jeu ne le charge plus.
- Testé en partie démo uniquement (menu développement, « Lancer une partie démo ») : aucune partie réelle lancée, rien d'écrit dans le Sheet.

### 1.2 Dessins 2D (§ 4)

Les 47 fichiers de `assets-2d/01` à `05` sont copiés sans modification dans `assets/sprites/01-motos … 05-decor` et ajoutés à `sw.js` (cache `green-master-v61`, 149 entrées, toutes vérifiées présentes). `99-non-retenus` n'est pas intégré.

Dans `index.html` :

- Les fonctions du § 4.2 (`makeRider`, `bikeTexture`, `makeBike`, `makeCar`, `makeCone`, `makeNature`, `makeAnimal`, `makeChevron`, `makeSignBoard`, `makeTriangle`, `makeDeer`, `groundShadow`, `flatShadow`, le bloc « Liberto en 3D toon », GLTFLoader et `MODELS_B64`) sont remplacées par un module de sprites : chaque SVG est lu, rendu dans un canvas (sRGB, anisotropie 4), puis affiché en `THREE.Sprite` face caméra avec `sprite.center.set(0.5, 0)` (ancrage au sol) et `alphaTest 0.5`.
- Hauteurs du § 4.3 appliquées : motos 1,7 m ; `voiture` 1,9 m, `utilitaire` 2,0 m, `livraison` 2,2 m, `voiture-en-panne` 2,6 m, `taxi` et `police` 1,9 m ; panneaux sur poteau 2,4 m ; balises 1,3 m ; feuillu 6 m, sapin 6,5 m, buisson 1,2 m, palmier 6 m, rochers 1 m (avant variation).
- Décor : variation de taille ±20 % et miroir d'un sprite sur deux, déterministes par segment (même paysage à chaque partie). Les panneaux ne sont jamais en miroir. Le miroir est fait par une seconde texture retournée (`repeat.x = -1`), car une échelle négative ne retourne pas un `Sprite` three.js.
- Ombres générées par le code supprimées (les dessins contiennent leur ombre).
- Joueur : trois images fixes, `liberto-moto-dos` tout droit, `liberto-penche-gauche` / `-droite` dès que l'inclinaison dépasse ±0,12 (voir choix 2.3). En chute, le sprite bascule (`material.rotation`) du côté de la chute.
- Feu arrière : au freinage, la pastille `#F6B82B` du dessin devient Rouge feu `#E94C2E` (texture « freinage » préparée au chargement pour chaque moto, joueur et rivaux).
- Dangers au sol (`flaque`, `huile`, `gravillons`, `nid-de-poule`, `débris`) : plans horizontaux posés sur la route, double face, qui suivent la pente du segment (sinon ils disparaissent en montée). Tailles : voir choix 2.1.
- Travaux : sept `cone-officiel` en quinconce (1,2 m) et `panneau-travaux-v2` (2,4 m) en tête. Animal : `chevreuil-v2` 2 m. Véhicule arrêté : `voiture-en-panne` 2,6 m (elle contient le triangle). Intersections : `panneau-danger` 2,4 m et `ambulance-profil` en miroir pour le véhicule qui traverse.
- Icônes d'alerte (cartes et marqueurs) : pictos officiels `route-glissante` (huile), `gravillons-officiel`, `nid-de-poule-officiel`, `cone-officiel` (travaux), `peau-de-banane` (débris), dessinés à 68 % dans la pastille ronde existante ; virage et intersection gardent les icônes LR existantes ; flaque, animal et véhicule arrêté gardent l'icône dessinée par le code (aucun picto livré).
- Nouveau : un `panneau-danger-virage-officiel` est posé à droite 55 segments (≈ 60 m) avant chaque virage serré, en plus de l'alerte copilote.
- Crédits de l'écran titre : « Dessins 2D : Fabien Thang, Liberty Rider ».

### 1.3 Contrôles du § 7

- Partie démo complète sans erreur console : ordinateur (pane navigateur, 800 × 600) et téléphone paysage simulé (760 × 400, `pointer: coarse`, joystick et bouton « Signaler »). 16 dangers sur 16 signalés par un pilote automatique, arrivée atteinte dans les deux cas.
- Les huit dangers ont été vérifiés à 45 m avec le crochet de débogage `window.G` (téléportation 45 m avant chacun) : tous visibles et identifiables, à une réserve près pour les gravillons (question 3.4).
- Joueur lisible en virage : les images penchées s'affichent bien à gauche et à droite.
- `sw.js` : aucun fichier manquant.

## 2. Choix pris sans Fabien (à valider)

2.1 **Taille des dangers au sol.** La passation demande 2,4 m de large. Avec la caméra du jeu (4,6 m au-dessus de la route, horizon bas), un dessin à plat de 2,4 m est écrasé à une poignée de pixels à 45 m : invisible. Les emprises de l'ancienne 3D ont été reprises : flaque 10 × 7 m, huile 9 × 6 m, nid-de-poule 6 × 4,5 m, débris 6 × 4 m, gravillons sur 80 % d'une demi-chaussée et toute la longueur du danger. Sur téléphone, ×1,3 en plus (comme avant). Les dessins sont donc étirés en profondeur, ce qui compense le double aplatissement (dessin déjà en perspective + plan vu de loin). À 25 m ils ont l'aspect du dessin.

2.2 **Débris posé à plat** alors que le dessin est en perspective (poutre et carton debout) : à plat il reste lisible à 25 m, et un sprite debout aurait flotté au-dessus de la route.

2.3 **Joueur en virage : trois images fixes** (tout droit / penché gauche / penché droite, seuil ±0,12 d'inclinaison), pas de rotation continue du dessin : une rotation de `liberto-moto-dos` aurait fait tourner l'ombre au sol.

2.4 **Feuillage Prasin 600 `#22795B`** à la place de `#37A77E` sur feuillu, sapin et buisson (§ 4.4, option b). Le fichier SVG n'est pas modifié : la couleur est remplacée au chargement. Pour revenir à l'option a (herbe plus claire) ou autre, c'est une ligne (`FOLIAGE` dans `index.html`).

2.5 **Sixième rival Bordeaux** : le jeu a six rivaux et cinq dessins. « Max » (Bordeaux `#611C35`) est dérivé de `rival-rouge.svg` par remplacement de `#E94C2E`. **Natasha**, qui était Azur `#4383E7` (réservé au joueur), passe en Ambre `#F5B72B`.

2.6 **Voitures du trafic** : une seule couleur livrée (`voiture-dos.svg` Majorelle). Le code en dérive des variantes Azur, Rose, Bordeaux, Prasin, Lunaire en remplaçant `#6369D1`, pour garder la variété d'avant.

2.7 **Véhicule qui traverse l'intersection** : `ambulance-profil.svg` en miroir, 4,8 m de long, à la place de l'ancien modèle 3D. `ambulance-dos.svg` et tous les `*-face.svg` ne sont pas utilisés : le jeu n'a pas de trafic en face.

2.8 **Icônes d'alerte** : les pictos officiels sont gardés dans leurs couleurs d'origine et posés dans la pastille ronde du jeu (fond Lunaire, liseré Anthracite), pour que l'icône « signalée » (coche) et « communautaire » restent celles du jeu.

2.9 **Hauteurs non précisées** dans la passation, fixées à l'usage : cône 1,2 m, chevreuil 2 m, ambulance de profil 4,8 m, panneau travaux 2,4 m. Butte d'herbe (`butte-herbe-officielle.svg`, 0,4 m) non utilisée : aucun emplacement « butte » dans le décor actuel.

2.10 `assets/vendor/addons/` retiré du cache (plus chargé par le jeu). `liberto-lab.html` ne fonctionne plus depuis la V2 (elle utilisait `models-bundle.js`, supprimé par la V2) ; laissé tel quel.

## 3. Questions pour Fabien (numérotées)

Pour chaque point : ce qu'il faut fournir (fichier, format, taille) ou décider. Format attendu pour tout nouveau dessin : SVG, `viewBox` commençant à 0, sans `width`/`height` ou avec les deux, aplats seulement, ombre au sol en aplat Anthracite incluse, fond transparent, même échelle que les dessins de la même famille.

3.1 **Arche de départ et d'arrivée** (§ 6, manquante) : fournir `03-signalisation/arche-depart.svg` et `arche-arrivee.svg` (ou un seul fichier), vue de face, largeur en jeu 2 × 11 m (toute la route), hauteur 6 m environ, pilier de chaque côté. En attendant, l'arche 3D du code est conservée.

3.2 **Bordures rouge et blanc et poteaux de bord de route** (§ 6, manquants en 2D) : décider s'ils restent dessinés par le code (bandes de couleur, poteaux blancs à tête rouge, comme aujourd'hui) ou fournir un motif SVG répétable pour la bordure (tuile de 2 × 0,6 m) et un `poteau.svg` (1,1 m).

3.3 **Mot « TAXI »** : `taxi-dos.svg` contient un `<text>` en `font-family="DejaVu Sans"` ; rendu dans un canvas, il prend la police par défaut du navigateur, pas Spline Sans. Fournir le même fichier avec le texte converti en tracés (vectorisé), ou confirmer que la police par défaut convient.

3.4 **Gravillons peu visibles** : la nappe de `gravillons.svg` est exactement de la couleur de la route (`#6C6A69`), seuls les cailloux se voient. À 45 m, c'est le moins lisible des huit dangers. Décider : garder, ou fournir une version avec nappe un ton plus clair (par exemple Mastic `#DFD9D2` à 30–40 % de présence, ou un semis de cailloux plus dense).

3.5 **Taille des dangers au sol** (choix 2.1) : valider les emprises agrandies, ou proposer une autre règle (par exemple un dessin « vu de loin » plus contrasté). Si Fabien préfère 2,4 m strict, prévenir que le danger ne se verra qu'à partir de 20 m environ.

3.6 **Pictos d'alerte manquants** : aucun picto officiel pour `flaque` (flaque d'eau), `animal` (animal sur la route) et `stalled` (véhicule arrêté) ; le jeu garde ses icônes dessinées par le code. Fournir trois SVG `04-dangers/flaque-officielle.svg`, `animal-officiel.svg`, `vehicule-arrete-officiel.svg`, carrés, même style que `nid-de-poule-officiel.svg` (viewBox 40 × 40, un seul aplat Ambre + traits Anthracite), ou dire lesquels des pictos existants (`chaussee-deformee-officielle`, `plaque-egout-officielle`, non utilisés aujourd'hui) doivent servir.

3.7 **Picto débris = peau de banane ?** `peau-de-banane-officielle.svg` a été pris pour l'icône « Débris sur la chaussée » et `route-glissante-officielle.svg` pour « Huile ». Confirmer, ou donner l'affectation voulue.

3.8 **Sixième rival et couleur de Natasha** (choix 2.5) : fournir `01-motos/rival-bordeaux.svg` (même construction que `rival-rouge.svg`, 512 px de haut rendu) si le dérivé automatique ne convient pas ; confirmer Natasha en Ambre ou donner une autre couleur de la palette (l'Azur reste au joueur).

3.9 **Couleurs des voitures du trafic** (choix 2.6) : confirmer la liste Azur, Rose, Bordeaux, Prasin, Lunaire, ou fournir une `voiture-dos` par couleur voulue.

3.10 **Feuillage** (choix 2.4) : valider Prasin 600 `#22795B`, ou choisir l'option a (herbe éclaircie, donner la teinte) ou une autre valeur.

3.11 **Phrase d'accueil** (§ 6, « à valider ») : la phrase de l'écran titre de la V2 est en ligne telle quelle. Donner la version définitive si elle change (texte brut, 2 lignes maximum).

3.12 **Première version de palmier, flaque, huile, gravillons, nid-de-poule, débris** (§ 6) : ces six dessins sont intégrés tels quels. Si des versions v2 arrivent, garder les mêmes noms de fichiers (ou donner les nouveaux noms) : le code ne référence que les noms, aucune autre modification ne sera nécessaire.

3.13 **Rivaux : quatre couleurs sur cinq non officielles** (§ 6) : confirmer que les cinq dessins livrés sont bien les définitifs, ou fournir les remplaçants aux mêmes noms.

3.14 **Dessins livrés mais non utilisés** : `ambulance-dos.svg`, les six `*-face.svg`, `panneau-virage-et-balise-officiel.svg`, `chaussee-deformee-officielle.svg`, `plaque-egout-officielle.svg`, `butte-herbe-officielle.svg`. Dire s'ils ont un usage prévu (trafic en face ? nouveaux dangers « chaussée déformée » et « plaque d'égout » ? butte dans le décor ?) ; sinon ils restent dans le dossier sans effet.

3.15 **Animation du joueur** : avant, le pilote faisait un signe du bras à un signalement manqué. Avec un dessin fixe, ce geste n'existe plus. Décider : rien, ou fournir `liberto-moto-dos-signe.svg` (même cadrage que `liberto-moto-dos.svg`, bras levé), affiché 0,8 s.

3.16 **Chute** : à la chute, le sprite du joueur ou du rival bascule de 75° du côté de la chute (rotation du dessin). Fournir si souhaité un `liberto-chute.svg` et un `rival-chute.svg` (moto au sol, même échelle), sinon la rotation reste.

## 4. Points techniques utiles pour la suite

- Toutes les correspondances fichier → objet sont dans `index.html`, table `SPRITE_FILES` (une ligne par sprite : chemin, hauteur de rendu en pixels, remplacements de couleur éventuels), hauteurs en mètres dans `DECOR`, `CAR_SPEC`, `makeHazardObject` et `makeBike`.
- Ajouter un dessin : le copier dans `assets/sprites/…`, l'ajouter à `SPRITE_FILES` et à la liste de `sw.js`, incrémenter `CACHE` dans `sw.js` (un fichier manquant dans la liste fait échouer tout le cache hors ligne).
- Le crochet `window.G` (fin de `index.html`) permet de se téléporter (`G.setPos`), de lire les dangers (`G.hazards()`) et de faire avancer le jeu image par image (`G.update(1/60)`, `G.render()`) pour vérifier un dessin sans jouer.
- Historique git : le commit 6546153 (back-office, autre session) a embarqué les fichiers V2 et les 47 sprites avant les commits « V2 Fabien » et « Sprites 2D » ; « V2 Fabien » ne contient donc que la section de `CREDITS.md`. Sans conséquence sur le site.
