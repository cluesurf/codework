<?php

declare(strict_types=1);

function loadRaw(bool $flag)
{
    return $flag ? 21 : 'bad';
}

function doubleCount(int $number): int
{
    return $number * 2;
}

echo doubleCount(loadRaw(true)) . PHP_EOL;

try {
    doubleCount(loadRaw(false));
} catch (TypeError $error) {
    echo 'contract error: ' . $error::class . PHP_EOL;
}
