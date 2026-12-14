<?php

declare(strict_types=1);

$original = [10, 20, 30];
$copy = $original;
$copy[0] = 99;

echo json_encode($original) . PHP_EOL;
echo json_encode($copy) . PHP_EOL;
