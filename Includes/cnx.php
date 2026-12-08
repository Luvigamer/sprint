<?php
$serveur = 'localhost';
$base = 'bdd_unreal_groupeX';
$utilisateur = 'user_unreal_gX';

// PHP lit le mot de passe configuré sur la machine.
$motDePasse = getenv('UNREAL_DB_PASSWORD');

try {
    $cnx = new PDO(
        "mysql:host=$serveur;dbname=$base;charset=utf8mb4",
        $utilisateur,
        $motDePasse
    );
} catch (PDOException $erreur) {
    http_response_code(500);
    exit('Connexion à la base indisponible.');
}
