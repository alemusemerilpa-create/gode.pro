<?php
// Connessione al database con PDO (da includere nelle pagine: $pdo = require __DIR__ . '/db.php';)
$cfg = require __DIR__ . '/config.php';
$pdo = new PDO(
    'mysql:host=' . $cfg['db_host'] . ';dbname=' . $cfg['db_name'] . ';charset=utf8mb4',
    $cfg['db_user'],
    $cfg['db_pass'],
    [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC]
);
return $pdo;
