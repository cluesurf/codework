<?php
require_once __DIR__ . '/code.php';

$limit = $argc > 1 ? (int)$argv[1] : 1000000;
[$count, $lastPrime, $total] = solveSieve($limit);
echo "{$count} {$lastPrime} {$total}\n";
