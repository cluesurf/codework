<?php

declare(strict_types=1);

function updateScore(): int
{
    $score = 10;
    $score = $score + 15;
    $score = 40;
    return $score;
}

echo updateScore() . PHP_EOL;
