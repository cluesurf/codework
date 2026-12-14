<?php

declare(strict_types=1);

/** @param list<int> $items */
function sumNonZero(array $items): int
{
    $total = 0;
    foreach ($items as $item) {
        if ($item === 0) {
            ;
        } else {
            $total += $item;
        }
    }
    return $total;
}

echo sumNonZero([0, 4, 0, 6]) . PHP_EOL;
echo sumNonZero([0, 0]) . PHP_EOL;
