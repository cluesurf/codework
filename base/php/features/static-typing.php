<?php

declare(strict_types=1);

// Verified ahead of time by PHPStan or Psalm and strictly enforced at call boundaries.
function lineTotal(int $unitPrice, int $quantity): int
{
    return $unitPrice * $quantity;
}

echo lineTotal(15, 3) . PHP_EOL;
