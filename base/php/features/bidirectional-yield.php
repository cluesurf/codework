<?php

declare(strict_types=1);

/** @return Generator<int, int, ?int, void> */
function runningTotal(int $start): Generator
{
    $total = $start;
    while (true) {
        $delta = yield $total;
        if ($delta === null) {
            return;
        }
        $total += $delta;
    }
}

$stream = runningTotal(10);
$outputs = [
    $stream->current(),
    $stream->send(5),
    $stream->send(3),
];

echo json_encode($outputs) . PHP_EOL;
