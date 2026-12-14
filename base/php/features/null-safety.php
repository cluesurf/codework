<?php

declare(strict_types=1);

// Paired with PHPStan or Psalm, nullable return types enforce explicit null handling.
function findCity(string $code): ?string
{
    return $code === 'BKY' ? 'Berkeley' : null;
}

function cityOrUnknown(string $code): string
{
    $city = findCity($code);
    return $city !== null ? $city : 'unknown';
}

echo cityOrUnknown('BKY') . PHP_EOL;
echo cityOrUnknown('ZZZ') . PHP_EOL;
