<?php
// Installatore temporaneo: crea le tabelle di database/schema.sql usando config.php.
// La pubblicazione automatica lo carica con un nome casuale, lo esegue una volta e lo cancella subito.
header('Content-Type: text/plain; charset=utf-8');
$cfg = require __DIR__ . '/config.php';
if (!$cfg['db_host'] || !$cfg['db_name'] || !$cfg['db_user']) { echo "MANCANO I SECRETS DEL DATABASE\n"; exit; }
try {
    $pdo = new PDO('mysql:host=' . $cfg['db_host'] . ';dbname=' . $cfg['db_name'] . ';charset=utf8mb4',
        $cfg['db_user'], $cfg['db_pass'], [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
} catch (Throwable $e) {
    echo "ERRORE DI CONNESSIONE: " . $e->getMessage() . "\n"; exit;
}
$sql = file_get_contents(__DIR__ . '/' . basename(__FILE__, '.php') . '.sql');
$sql = preg_replace('/^\s*--.*$/m', '', $sql);
$n = 0;
foreach (preg_split('/;\s*$/m', $sql) as $stmt) {
    $stmt = trim($stmt);
    if ($stmt === '') continue;
    try { $pdo->exec($stmt); $n++; }
    catch (Throwable $e) { echo "ERRORE SQL: " . $e->getMessage() . "\n"; exit; }
}
$tabs = $pdo->query('SHOW TABLES')->fetchAll(PDO::FETCH_COLUMN);
echo "OK: $n istruzioni eseguite. Tabelle: " . implode(', ', $tabs) . "\n";
