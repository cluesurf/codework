<?php

declare(strict_types=1);

function describeAny(mixed $value): string
{
    return match (true) {
        is_int($value) => (string) $value,
        is_string($value) => $value,
        is_bool($value) => $value ? 'true' : 'false',
        default => get_debug_type($value),
    };
}

echo describeAny(42) . PHP_EOL;
echo describeAny('ok') . PHP_EOL;
echo describeAny(true) . PHP_EOL;
