<?php

declare(strict_types=1);

$point = ['x' => 3, 'y' => 4];
['x' => $x, 'y' => $y] = $point;

$pair = ['Ada', 42];
[$name, $score] = $pair;

echo "x={$x}, y={$y}" . PHP_EOL;
echo "name={$name}, score={$score}" . PHP_EOL;
