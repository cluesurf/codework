<?php

declare(strict_types=1);

function clamp(int $value, int $low, int $high): int
{
    if ($value < $low) {
        return $low;
    }
    if ($value > $high) {
        return $high;
    }
    return $value;
}

echo clamp(15, 0, 10) . PHP_EOL;
echo clamp(-3, 0, 10) . PHP_EOL;
echo clamp(7, 0, 10) . PHP_EOL;
