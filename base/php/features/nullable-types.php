<?php

declare(strict_types=1);

function findNick(int $id): ?string
{
    return $id === 1 ? 'ada' : null;
}

function nickLength(int $id): int
{
    $nick = findNick($id);
    if ($nick === null) {
        return 0;
    }
    return strlen($nick);
}

echo nickLength(1) . PHP_EOL;
echo nickLength(9) . PHP_EOL;
