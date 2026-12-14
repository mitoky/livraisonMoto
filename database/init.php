<?php

$dbFile  = __DIR__ . '/database.sqlite';
$sqlFile = __DIR__ . '/create_tables.sql';

try {
    $pdo = new PDO('sqlite:' . $dbFile);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    $sql = file_get_contents($sqlFile);
    $pdo->exec($sql);

    echo "Base de données créée avec succès : $dbFile\n";
} catch (PDOException $e) {
    echo "Erreur : " . $e->getMessage() . "\n";
}