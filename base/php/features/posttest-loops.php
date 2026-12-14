<?php

declare(strict_types=1);

function countDigits(int $number): int
{
    $digits = 0;
    do {
        $number = intdiv($number, 10);
        $digits += 1;
    } while ($number > 0);
    return $digits;
}

echo countDigits(0) . PHP_EOL;
echo countDigits(4096) . PHP_EOL;
