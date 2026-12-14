<?php

declare(strict_types=1);

function fail(string $message): never
{
    throw new RuntimeException($message);
}

function requirePositive(int $number): int
{
    if ($number > 0) {
        return $number;
    }
    fail('Expected positive integer');
}

echo requirePositive(8) . PHP_EOL;
