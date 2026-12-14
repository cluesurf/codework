<?php

declare(strict_types=1);

function findDuplicate(string $text): ?string
{
    if (preg_match('/\b([a-z]+)\s+\1\b/', $text, $matches) === 1) {
        return $matches[1];
    }
    return null;
}

echo (findDuplicate('the the cat') ?? 'none') . PHP_EOL;
echo (findDuplicate('the cat sat') ?? 'none') . PHP_EOL;
