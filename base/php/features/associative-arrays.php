<?php

declare(strict_types=1);

function lookupUpdatedScore(string $student): int
{
    $scores = [
        'ada' => 95,
        'lin' => 88,
        'sam' => 91,
    ];
    $scores['lin'] = 92;
    return $scores[$student];
}

echo lookupUpdatedScore('lin') . PHP_EOL;
echo lookupUpdatedScore('ada') . PHP_EOL;
