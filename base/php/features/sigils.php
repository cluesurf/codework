<?php

declare(strict_types=1);

// PHP marks every variable binding with a leading $ sigil, distinct from constants and functions.
function summarizeSigils(): int
{
    $count = 2;
    $scores = [10, 20];
    $meta = ['active' => 1];

    return $meta['active'] === 1 ? $count + count($scores) : 0;
}

echo summarizeSigils() . PHP_EOL;
