<?php

declare(strict_types=1);

$binary = 0b101010;
$octal = 0o52;
$hexadecimal = 0x2A;

$allEqual = ($binary === 42) && ($octal === 42) && ($hexadecimal === 42);
echo ($allEqual ? 'true' : 'false') . PHP_EOL;
echo "{$binary}, {$octal}, {$hexadecimal}" . PHP_EOL;
