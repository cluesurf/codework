<?php

declare(strict_types=1);

$maskA = 0b1100;
$maskB = 0b1010;

$bitAnd = $maskA & $maskB;
$bitOr = $maskA | $maskB;
$bitXor = $maskA ^ $maskB;
$bitNot4 = (~$maskA) & 0b1111;

echo "{$bitAnd}, {$bitOr}, {$bitXor}, {$bitNot4}" . PHP_EOL;
