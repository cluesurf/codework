<?php

declare(strict_types=1);

/** @return array{int, int} */
function dynamicSequence(): array
{
    $slot = 10;
    $sum = $slot + 5;

    $slot = 'ten';
    $length = strlen($slot);

    return [$sum, $length];
}

echo json_encode(dynamicSequence()) . PHP_EOL;
