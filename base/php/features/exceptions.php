<?php

declare(strict_types=1);

function parsePositive(string $text): int
{
    $value = filter_var($text, FILTER_VALIDATE_INT);
    if ($value === false || $value <= 0) {
        throw new InvalidArgumentException("Expected positive integer, got {$text}");
    }
    return $value;
}

function safePositive(string $text): int
{
    try {
        return parsePositive($text);
    } catch (InvalidArgumentException) {
        return 0;
    }
}

echo safePositive('12') . PHP_EOL;
echo safePositive('-4') . PHP_EOL;
