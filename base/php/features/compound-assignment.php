<?php

declare(strict_types=1);

/** @param list<int> $counts */
function bumpSlot(array &$counts, callable $getIndex): void
{
    $counts[$getIndex()] += 5;
}

$counts = [10, 20];
$callCounter = 0;
$getIndex = static function () use (&$callCounter): int {
    $callCounter += 1;
    return 1;
};

bumpSlot($counts, $getIndex);
echo json_encode($counts) . " (calls={$callCounter})" . PHP_EOL;
