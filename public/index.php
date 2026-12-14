<?php
require __DIR__ . '/../vendor/autoload.php';

Flight::route('/', function () {
    echo 'Flight fonctionne !';
});

Flight::start();