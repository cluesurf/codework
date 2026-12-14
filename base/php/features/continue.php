<?php

declare(strict_types=1);

/** @param list<int> $items */
function sumPositive(array $items): int
{
    $total = 0;
    foreach ($items as $item) {
        if ($item < 0) {
            continue;
        }
        $total += $item;
    }
    return $total;
}

echo sumPositive([3, -1, 4, -2, 5]) . PHP_EOL;
echo sumPositive([-5, -1]) . PHP_EOL;
