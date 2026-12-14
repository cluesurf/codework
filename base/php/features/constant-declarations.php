<?php

declare(strict_types=1);

const MAX_RETRIES = 3;

function totalAttempts(int $extra): int
{
    return MAX_RETRIES + $extra;
}

echo totalAttempts(2) . PHP_EOL;
