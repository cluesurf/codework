<?php

declare(strict_types=1);

function swapValues(int &$left, int &$right): void
{
    [$left, $right] = [$right, $left];
}

$alpha = 10;
$beta = 25;
swapValues($alpha, $beta);

echo "alpha={$alpha}, beta={$beta}" . PHP_EOL;
