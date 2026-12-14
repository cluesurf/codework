<?php

declare(strict_types=1);

$leftShift = 3 << 2;
$arithmeticRight = -16 >> 2;
$logicalRight32 = (-16 & 0xFFFFFFFF) >> 2;

echo $leftShift . PHP_EOL;
echo $arithmeticRight . PHP_EOL;
echo $logicalRight32 . PHP_EOL;
