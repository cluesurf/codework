<?php

declare(strict_types=1);

// Requires ZTS PHP with ext-parallel (pecl install parallel).
use parallel\Runtime;

/**
 * @param list<int> $left
 * @param list<int> $right
 */
function threadedSum(array $left, array $right): int
{
    $workerA = new Runtime();
    $workerB = new Runtime();

    $futureA = $workerA->run(static fn(array $values): int => array_sum($values), [$left]);
    $futureB = $workerB->run(static fn(array $values): int => array_sum($values), [$right]);

    return $futureA->value() + $futureB->value();
}

echo threadedSum([1, 2, 3], [4, 5, 6]) . PHP_EOL;
