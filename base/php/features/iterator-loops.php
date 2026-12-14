<?php

declare(strict_types=1);

/** @param iterable<string> $words */
function totalChars(iterable $words): int
{
    $total = 0;
    foreach ($words as $word) {
        $total += strlen($word);
    }
    return $total;
}

echo totalChars(['ant', 'bear', 'cat']) . PHP_EOL;
echo totalChars([]) . PHP_EOL;
