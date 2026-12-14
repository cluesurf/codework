<?php

declare(strict_types=1);

function displayName(?string $nickname): string
{
    return $nickname === null ? 'guest' : $nickname;
}

$nickname = null;
echo displayName($nickname) . PHP_EOL;
echo displayName('Ada') . PHP_EOL;
