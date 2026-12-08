<<<<<<< HEAD
# UnReal Games — Festival de Jeux de Rôle (RPG-PLAYERS)
Application web de gestion du festival **UnReal Games** organisé par l'association 
**RPG-PLAYERS** (Lackrum, Calvados) les **22 et 23 mars 2027**.
---
## Équipe & Organisation Agile (Groupe X)
* **Membres du groupe :** Prénom Nom 1, Prénom Nom 2, Prénom Nom 3, Prénom 
Nom 4
* **Tableau Trello / Planner :** https://wuw-luvi.vercel.app/partage/B-q_DCxt4HBbFTPrjo3Il1i8P-K6Rrhg
* **Module spécifique (Sprint 5) :** [Ex. Gestion des places et jauge par table / 
Créneaux horaires / Espace MJ / Dashboard & Export CSV]
---
## Technologies utilisées
* **Front-end :** HTML5, CSS3, Bootstrap 5, JavaScript natif (Vanilla JS / `fetch`)
* **Back-end :** PHP 8 (PDO)
* **Base de données :** MySQL / MariaDB (`bdd_unreal_groupeX`)
4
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
│ ├── cnx.php # Connexion PDO sécurisée (compte dédié 
user_unreal_gX)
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
1. Cloner le dépôt dans le répertoire web du serveur local (`www` sous WampServer ou 
`htdocs` sous XAMPP) :
 ```bash
 git clone https://github.com/votre-utilisateur/SiteUnRealGame_GroupeX.git
 ```
5
2. Importer le script `BDD_sql/bdd_unreal.sql` dans **phpMyAdmin** pour créer la 
base `bdd_unreal_groupeX`, insérer le jeu d'essai et créer l'utilisateur SQL dédié 
`user_unreal_gX`.
3. Vérifier les paramètres de connexion dans `Includes/cnx.php` (compte 
`user_unreal_gX` uniquement, sans utiliser `root`).
4. Accéder au site via le navigateur : 
`http://localhost/SiteUnRealGame_GroupeX/SiteWeb/index.php`.
---
## Aperçu visuel de l'application
*(Glissez-déposez ici vos captures d'écran directement dans l'éditeur GitHub : page 
d'accueil, catalogue filtré, formulaire d'inscription, espace d'administration)*
