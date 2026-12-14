<?php

declare(strict_types=1);

/** @return Generator<int, int> */
function fibonacci(): Generator
{
    [$current, $next] = [0, 1];
    while (true) {
        yield $current;
        [$current, $next] = [$next, $current + $next];
    }
}

/** @return list<int> */
function take(int $count, iterable $stream): array
{
    $result = [];
    foreach ($stream as $value) {
        $result[] = $value;
        if (count($result) === $count) {
            break;
        }
    }
    return $result;
}

echo json_encode(take(6, fibonacci())) . PHP_EOL;
