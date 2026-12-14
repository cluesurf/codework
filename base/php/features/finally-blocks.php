<?php

declare(strict_types=1);

/** @param list<string> $log */
function runWithCleanup(bool $shouldFail, array &$log): void
{
    $log[] = 'open';
    try {
        if ($shouldFail) {
            throw new RuntimeException('boom');
        }
    } finally {
        $log[] = 'closed';
    }
}

$cleanLog = [];
runWithCleanup(false, $cleanLog);

$errorLog = [];
try {
    runWithCleanup(true, $errorLog);
} catch (RuntimeException) {
}

echo json_encode($cleanLog) . PHP_EOL;
echo json_encode($errorLog) . PHP_EOL;
