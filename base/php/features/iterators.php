<?php

declare(strict_types=1);

function filterOdd(iterable $values): Generator
{
    foreach ($values as $value) {
        if ($value % 2 !== 0) { yield $value; }
    }
}

function mapSquare(iterable $values): Generator
{
    foreach ($values as $value) {
        yield $value * $value;
    }
}

function oddSquareSum(iterable $values): int
{
    $total = 0;
    foreach (mapSquare(filterOdd($values)) as $squared) {
        $total += $squared;
    }
    return $total;
}

echo oddSquareSum([1, 2, 3, 4, 5]) . PHP_EOL;
