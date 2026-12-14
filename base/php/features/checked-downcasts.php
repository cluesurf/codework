<?php

declare(strict_types=1);

function stringLengthOrMinusOne(mixed $value): int
{
    return is_string($value) ? strlen($value) : -1;
}

echo stringLengthOrMinusOne('hello') . PHP_EOL;
echo stringLengthOrMinusOne(42) . PHP_EOL;
