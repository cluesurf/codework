<?php

declare(strict_types=1);

function lookupPort(string $service): int
{
    $ports = [
        'http' => 80,
        'https' => 443,
        'ssh' => 22,
    ];
    return $ports[$service];
}

echo lookupPort('https') . PHP_EOL;
echo lookupPort('ssh') . PHP_EOL;
