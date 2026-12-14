<?php

declare(strict_types=1);

function concat(string $first, string $second, string $third = ''): string
{
    return $first . $second . $third;
}

$first = 'Ada';
$last = 'Lovelace';
$fullName = $first . ' ' . $last;

echo $fullName . PHP_EOL;
echo concat('v', '2') . PHP_EOL;
