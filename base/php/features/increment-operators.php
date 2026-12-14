<?php

declare(strict_types=1);

$counter = 5;
$before = $counter++;
$after = ++$counter;

echo "before={$before}, after={$after}, counter={$counter}" . PHP_EOL;
