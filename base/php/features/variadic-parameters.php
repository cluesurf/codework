<?php

declare(strict_types=1);

function sumAll(int ...$values): int
{
    return array_sum($values);
}

echo sumAll(1, 2, 3, 4) . PHP_EOL;
echo sumAll() . PHP_EOL;
