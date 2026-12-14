<?php

declare(strict_types=1);

$colors = [
    'red',
    'green',
    'blue',
];

function joinTwo(
    string $first,
    string $second,
): string {
    return "{$first}-{$second}";
}

echo count($colors) . PHP_EOL;
echo joinTwo('red', 'blue',) . PHP_EOL;
