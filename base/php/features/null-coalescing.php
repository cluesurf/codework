<?php

declare(strict_types=1);

function resolveTimeout(?int $timeout): int
{
    return $timeout ?? 30;
}

echo resolveTimeout(null) . PHP_EOL;
echo resolveTimeout(0) . PHP_EOL;
echo resolveTimeout(10) . PHP_EOL;
