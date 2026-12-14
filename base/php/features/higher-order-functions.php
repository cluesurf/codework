<?php

declare(strict_types=1);

/** @param callable(int): int $operation */
function applyTwice(callable $operation, int $value): int
{
    return $operation($operation($value));
}

echo applyTwice(static fn(int $x): int => $x + 3, 4) . PHP_EOL;
echo applyTwice(static fn(int $x): int => $x * 2, 3) . PHP_EOL;
