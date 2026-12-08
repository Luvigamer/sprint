<?php

$host = 'localhost';
$port = 3306;
$dbname = 'bdd_unreal_groupeX';
$user = 'user_unreal_groupeX';
$pass = getenv('UNREAL_DB_PASSWORD');
$charset = 'utf8mb4';

$dsn = "mysql:host=$host;port=$port;dbname=$dbname;charset=$charset";

$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES => false,
];

try {
    $cnx = new PDO($dsn, $user, $pass, $options);
} catch (PDOException $erreur) {
    error_log('Erreur PDO : ' . $erreur->getMessage());
    die('Impossible de se connecter à la base de données.');
}