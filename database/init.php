<?php

declare(strict_types=1);

// Initialise la base : php database/init.php
$pdo = new PDO('sqlite:' . __DIR__ . '/base.sqlite');
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

$pdo->exec('CREATE TABLE IF NOT EXISTS user (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL UNIQUE
)');

$statement = $pdo->prepare('INSERT OR IGNORE INTO user (nom) VALUES (:nom)');
$statement->execute(['nom' => 'mereo']);

echo "Base prête : database/base.sqlite
";
