<?php

declare(strict_types=1);

// PHP case-folds function, method, and class names (variables remain case-sensitive).
function TotalCount(int $delta = 0): int
{
    static $value = 0;
    $value += $delta;
    return $value;
}

function runCounter(): int
{
    totalcount(1);
    totalcount(1);
    return TOTALCOUNT();
}

echo runCounter() . PHP_EOL;
