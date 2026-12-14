<?php

declare(strict_types=1);

// Compute twice the supplied integer value.
function doubleValue(int $number): int
{
    return $number * 2; // multiply input by 2
}

echo doubleValue(6) . PHP_EOL;
echo doubleValue(-3) . PHP_EOL;
