# UnReal Games — Sprint 1

1. Vérifier le numéro de groupe. Remplacer le `X` dans le nom du dossier, le script SQL et `Includes/cnx.php` lorsque le numéro est confirmé.
2. Préparer une copie privée de `BDD_sql/bdd_unreal.sql`. Remplacer `__MOT_DE_PASSE_SQL__` par un mot de passe dédié et `__HASH_ADMIN__` par le résultat de `password_hash($motDePasseAdmin, PASSWORD_DEFAULT)` en PHP. Le compte du site s'appelle `admin`. Ses identifiants sont distincts du compte SQL.
3. Démarrer MySQL ou MariaDB dans WampServer et importer la copie privée dans phpMyAdmin avec un compte habilité à créer une base et un utilisateur. Garder la copie privée hors du dépôt.
4. Fournir `UNREAL_DB_PASSWORD` à l'environnement de PHP avec le même mot de passe SQL. Les réglages facultatifs `UNREAL_DB_HOST` et `UNREAL_DB_PORT` valent par défaut `localhost` et `3306`.
5. Vérifier dans phpMyAdmin les 14 jeux, 11 participants, 3 inscriptions de test et le compte admin. Le compte applicatif doit avoir les droits SELECT, INSERT, UPDATE et DELETE sur la base du projet.

Les thèmes et les descriptions des jeux pourront être renseignés lorsque ces informations seront disponibles.

## Installation locale — Sprint 1

1. Vérifier le numéro de groupe. Remplacer le `X` dans le nom du dossier, le script SQL et `Includes/cnx.php` lorsque le numéro est confirmé.
2. Préparer une copie privée de `BDD_sql/bdd_unreal.sql`. Remplacer `__MOT_DE_PASSE_SQL__` par un mot de passe dédié et `__HASH_ADMIN__` par le résultat de `password_hash($motDePasseAdmin, PASSWORD_DEFAULT)` en PHP. Le compte du site s'appelle `admin`. Ses identifiants sont distincts du compte SQL.
3. Démarrer MySQL ou MariaDB dans WampServer et importer la copie privée dans phpMyAdmin avec un compte habilité à créer une base et un utilisateur. Garder la copie privée hors du dépôt.
4. Fournir `UNREAL_DB_PASSWORD` à l'environnement de PHP avec le même mot de passe SQL. Les réglages facultatifs `UNREAL_DB_HOST` et `UNREAL_DB_PORT` valent par défaut `localhost` et `3306`.
5. Vérifier dans phpMyAdmin les 14 jeux, 11 participants, 3 inscriptions de test et le compte admin. Le compte applicatif doit avoir les droits SELECT, INSERT, UPDATE et DELETE sur la base du projet.

Les thèmes et les descriptions des jeux pourront être renseignés lorsque ces informations seront disponibles.
