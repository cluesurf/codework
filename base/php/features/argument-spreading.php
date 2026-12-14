<?php

declare(strict_types=1);

function sumThree(int $first, int $second, int $third): int
{
    return $first + $second + $third;
}

$numbers = [4, 5, 6];
echo sumThree(...$numbers) . PHP_EOL;
echo sumThree(...[10, -3, 2]) . PHP_EOL;
