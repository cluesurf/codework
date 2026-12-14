<?php

declare(strict_types=1);

$level = 1;

$readSnapshot = static function () use ($level): int {
    return $level;
};

$readLive = static function () use (&$level): int {
    return $level;
};

$level = 9;

echo $readSnapshot() . PHP_EOL;
echo $readLive() . PHP_EOL;
