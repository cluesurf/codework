<?php

declare(strict_types=1);

/**
 * PHPStan and Psalm enforce PHPDoc @template generic parameters statically.
 *
 * @template T
 * @param list<T> $items
 * @param T $fallback
 * @return T
 */
function firstOrDefault(array $items, mixed $fallback): mixed
{
    return $items[0] ?? $fallback;
}

echo firstOrDefault([10, 20], 0) . PHP_EOL;
echo firstOrDefault([], 'none') . PHP_EOL;
