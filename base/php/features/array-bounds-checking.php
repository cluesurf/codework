<?php

declare(strict_types=1);

/** @param SplFixedArray<int> $numbers */
function readAt(SplFixedArray $numbers, int $index): int
{
    return $numbers[$index];
}

$numbers = SplFixedArray::fromArray([10, 20, 30]);
echo readAt($numbers, 2) . PHP_EOL;

try {
    readAt($numbers, 5);
} catch (RuntimeException $error) {
    echo 'bounds error: ' . $error->getMessage() . PHP_EOL;
}
