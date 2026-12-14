<?php

declare(strict_types=1);

function formatStatus(string $name, int $unreadCount): string
{
    return "Hello, {$name} ({$unreadCount} unread)";
}

echo formatStatus('Ada', 3) . PHP_EOL;
