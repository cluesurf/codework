<?php

declare(strict_types=1);

function halvings(int $number): int
{
    $steps = 0;
    while ($number > 1) {
        $number = intdiv($number, 2);
        $steps += 1;
    }
    return $steps;
}

echo halvings(16) . PHP_EOL;
echo halvings(1) . PHP_EOL;
