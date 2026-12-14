<?php

declare(strict_types=1);

function classify(int $temperature): string
{
    $tier = $temperature >= 30
        ? 'hot'
        : ($temperature >= 15 ? 'mild' : 'cold');
    return $tier;
}

echo classify(32) . PHP_EOL;
echo classify(20) . PHP_EOL;
echo classify(5) . PHP_EOL;
