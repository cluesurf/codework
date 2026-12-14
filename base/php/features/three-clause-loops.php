<?php

declare(strict_types=1);

function sumPowersBelow(int $limit): int
{
    $total = 0;
    for ($x = 1; $x < $limit; $x *= 2) {
        $total += $x;
    }
    return $total;
}

echo sumPowersBelow(100) . PHP_EOL;
echo sumPowersBelow(10) . PHP_EOL;
