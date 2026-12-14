<?php

declare(strict_types=1);

/** @param list<string> $words */
function countLongWords(array $words): int
{
    $count = 0;
    foreach ($words as $word) {
        if (($length = strlen($word)) > 3) {
            $count += 1;
        }
    }
    return $count;
}

echo countLongWords(['cat', 'apple', 'dog', 'banana']) . PHP_EOL;
echo countLongWords(['a', 'to', 'be']) . PHP_EOL;
