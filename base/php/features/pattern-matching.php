<?php

declare(strict_types=1);

function classifyScore(int $score): string
{
    return match (true) {
        $score === 100 => 'perfect',
        $score >= 80 && $score <= 99 => 'strong',
        $score >= 60 && $score <= 79 => 'passing',
        default => 'retry',
    };
}

echo classifyScore(100) . PHP_EOL;
echo classifyScore(88) . PHP_EOL;
echo classifyScore(65) . PHP_EOL;
echo classifyScore(42) . PHP_EOL;
