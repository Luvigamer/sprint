<?php
// Le mot de passe SQL est fourni par l'environnement local.
$motDePasse = getenv('UNREAL_DB_PASSWORD');
if ($motDePasse === false || $motDePasse === '') {
    http_response_code(500);
    exit('Connexion à la base indisponible.');
}

$hote = getenv('UNREAL_DB_HOST') ?: 'localhost';
$port = getenv('UNREAL_DB_PORT') ?: '3306';

try {
    $cnx = new PDO(
        "mysql:host=$hote;port=$port;dbname=bdd_unreal_groupeX;charset=utf8mb4",
        'user_unreal_gX',
        $motDePasse,
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES => false,
        ]
    );
} catch (PDOException $exception) {
    error_log('UnReal Games : échec de la connexion PDO.');
    http_response_code(500);
    exit('Connexion à la base indisponible.');
}
