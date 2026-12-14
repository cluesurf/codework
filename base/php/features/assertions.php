<?php

declare(strict_types=1);

function positiveRatio(float $numerator, float $denominator): float
{
    assert($denominator > 0.0, 'denominator must be positive');
    return $numerator / $denominator;
}

echo positiveRatio(10.0, 2.0) . PHP_EOL;

try {
    positiveRatio(10.0, 0.0);
} catch (AssertionError $error) {
    echo "assertion failed: {$error->getMessage()}" . PHP_EOL;
}
