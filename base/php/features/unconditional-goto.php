<?php

declare(strict_types=1);

function process(bool $firstOk, bool $secondOk): string
{
    $status = 'ok';
    if (!$firstOk) {
        $status = 'err1';
        goto cleanup;
    }
    if (!$secondOk) {
        $status = 'err2';
        goto cleanup;
    }

    cleanup:
    return $status . '+cleaned';
}

echo process(true, true) . PHP_EOL;
echo process(false, true) . PHP_EOL;
