<?php
$config = require __DIR__ . '/../app/config/config.php';

$pdo = new PDO($config['db_dsn']);
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
$pdo->exec('PRAGMA foreign_keys = ON;');

$pdo->exec(file_get_contents(__DIR__ . '/create_tables.sql'));
$pdo->exec(file_get_contents(__DIR__ . '/insert_data.sql'));

echo "Base créée et données insérées.\n";