# UnReal Games — Festival de Jeux de Rôle (RPG-PLAYERS)
Application web de gestion du festival **UnReal Games** organisé par l'association 
**RPG-PLAYERS** (Lackrum, Calvados) les **20 et 21 mars 2027**.
---
## Équipe & Organisation Agile (Groupe X)
<<<<<<< HEAD
* **Membres du groupe :** Gascoin Enzo, Vignaud Lucas, Ducros Maé
=======
* **Membres du groupe :** Prénom Nom 1, Prénom Nom 2, Prénom Nom 3
>>>>>>> 18fa381591b11c2056e164da9db52e5a98455c36
* **Tableau Trello / Planner :** https://wuw-luvi.vercel.app/partage/B-q_DCxt4HBbFTPrjo3Il1i8P-K6Rrhg
* **Module spécifique (Sprint 5) :** [Ex. Gestion des places et jauge par table / 
Créneaux horaires / Espace MJ / Dashboard & Export CSV]
---
## Technologies utilisées
* **Front-end :** HTML5, CSS3, Bootstrap 5, JavaScript natif (Vanilla JS / `fetch`)
* **Back-end :** PHP 8 (PDO)
* **Base de données :** MySQL / MariaDB (`bdd_unreal_groupeX`)
---
## Arborescence du projet
```text
SiteUnRealGame_GroupeX/
├── BDD_sql/
│ └── bdd_unreal.sql # Création des tables, jeu d'essai et compte SQL dédié
├── CSS/
│ └── style.css # Feuille de style personnalisée
├── Images/ # Visuels libres de droits (Unsplash, Pixabay, Pexels)
├── JS/
│ └── validation.js # Validation des formulaires et requêtes fetch()
├── Includes/
│ ├── cnx.php # Connexion PDO avec le compte user_unreal_gX
│ ├── header.php # En-tête et menu Bootstrap commun
│ └── footer.php # Pied de page commun et lien RGPD
└── SiteWeb/
 ├── index.php # Accueil et présentation de l'événement
 ├── list_jeux.php # Catalogue par thématique + inscrits en temps réel
 ├── inscription.php # Formulaire d'inscription multi-jeux
 ├── login.php # Connexion espace organisateur
 ├── logout.php # Déconnexion
 ├── list_participants.php # Gestion des participants (Admin)
 ├── traitement_jeux.php # CRUD des jeux de rôle (Admin)
 ├── traitement_participants.php # CRUD des inscriptions (Admin)
 └── mentions_legales.php # Mentions légales et politique RGPD
```
---
## Installation en local

1. Démarrer WampServer. Si le dépôt se trouve dans `C:\wamp64\www\sprint`, l’accueil est accessible sur [localhost](http://localhost/sprint/SiteWeb/index.php).
2. Pour une première installation, faire une copie privée de `BDD_sql/bdd_unreal.sql`. Remplacer `__MOT_DE_PASSE_SQL__` par le mot de passe du compte MySQL et `__HASH_ADMIN__` par le résultat de la fonction PHP `password_hash` appliquée au mot de passe choisi pour l’admin du site.
3. Importer cette copie dans phpMyAdmin sur une base sans tables. Après le premier import, utiliser la base existante.
4. Donner à PHP le mot de passe du compte MySQL avec la variable d’environnement `UNREAL_DB_PASSWORD`. Le site se connecte avec ce compte via `Includes/cnx.php`.

## Démo du Sprint 1

Montrer dans phpMyAdmin les 14 jeux, les 11 participants, les 3 inscriptions de test et le compte admin. Les pages du site sont préparées dans le dossier `SiteWeb`.

## Aperçu visuel de l'application
*(Glissez-déposez ici vos captures d'écran directement dans l'éditeur GitHub : page 
d'accueil, catalogue filtré, formulaire d'inscription, espace d'administration)*
