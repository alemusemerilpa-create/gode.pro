<?php
// Pagina iniziale provvisoria: elenca i giochi pubblicati
$pdo = require __DIR__ . '/db.php';
$giochi = $pdo->query("SELECT titolo, slug, prezzo_cent FROM giochi WHERE stato = 'pubblicato' ORDER BY pubblicato_il DESC LIMIT 24")->fetchAll();
?><!doctype html>
<html lang="it">
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Gode</title></head>
<body>
<h1>Gode</h1>
<?php if (!$giochi): ?><p>Ancora nessun gioco pubblicato.</p><?php endif; ?>
<ul>
<?php foreach ($giochi as $g): ?>
  <li><?= htmlspecialchars($g['titolo']) ?> — <?= $g['prezzo_cent'] ? number_format($g['prezzo_cent'] / 100, 2, ',', '.') . ' €' : 'Gratis' ?></li>
<?php endforeach; ?>
</ul>
</body>
</html>
