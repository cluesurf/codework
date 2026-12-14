<?php

declare(strict_types=1);

function addTenLocally(int $amount): int
{
    $amount = $amount + 10;
    return $amount;
}

$price = 50;
$updated = addTenLocally($price);

echo "returned={$updated}, price={$price}" . PHP_EOL;
