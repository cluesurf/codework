<?php

declare(strict_types=1);

function addOne(int $number): int
{
    return $number + 1;
}

function square(int $number): int
{
    return $number * $number;
}

/** @param list<callable(int): int> $operations */
function applyAll(array $operations, int $value): int
{
    foreach ($operations as $operation) {
        $value = $operation($value);
    }
    return $value;
}

echo applyAll([addOne(...), square(...)], 3) . PHP_EOL;
