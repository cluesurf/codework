<?php

declare(strict_types=1);

/** @param list<int> $numbers */
function firstEven(array $numbers): int
{
    foreach ($numbers as $number) {
        if ($number % 2 === 0) {
            return $number;
        }
    }
    return -1;
}

echo firstEven([1, 3, 8, 10]) . PHP_EOL;
echo firstEven([1, 3, 5]) . PHP_EOL;
