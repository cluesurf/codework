<?php

declare(strict_types=1);

/** @param list<string> $log */
function recordSign(int $number, array &$log): void
{
    if ($number > 0) {
        $log[] = 'pos';
    } elseif ($number === 0) {
        $log[] = 'zero';
    } else {
        $log[] = 'neg';
    }
}

$log = [];
recordSign(4, $log);
recordSign(0, $log);
recordSign(-9, $log);
echo json_encode($log) . PHP_EOL;
