<?php

declare(strict_types=1);

function reformat(string $isoDate): string
{
    return (string) preg_replace('/^(\d{4})-(\d{2})-(\d{2})$/', '$2/$3/$1', $isoDate);
}

echo reformat('2026-12-13') . PHP_EOL;
echo reformat('1999-01-05') . PHP_EOL;
