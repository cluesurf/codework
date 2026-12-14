<?php

declare(strict_types=1);

// Static analyzers (PHPStan, Psalm) infer list<int> and int directly from initializers.
function sumDoubled(): int
{
    $numbers = [1, 2, 3];
    $doubled = array_map(static fn($value) => $value * 2, $numbers);
    return array_sum($doubled);
}

echo sumDoubled() . PHP_EOL;
