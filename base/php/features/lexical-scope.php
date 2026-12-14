<?php

declare(strict_types=1);

$base = 10;
$addBase = static fn(int $x): int => $x + $base;

function callWithLocalBase(callable $addBase): int
{
    $base = 100;
    return $addBase(5);
}

echo callWithLocalBase($addBase) . PHP_EOL;
