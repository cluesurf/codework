<?php

declare(strict_types=1);

function isWeekend(string $day): bool
{
    return match ($day) {
        'Sat', 'Sun' => true,
        default => false,
    };
}

echo (isWeekend('Sat') ? 'true' : 'false') . PHP_EOL;
echo (isWeekend('Sun') ? 'true' : 'false') . PHP_EOL;
echo (isWeekend('Mon') ? 'true' : 'false') . PHP_EOL;
