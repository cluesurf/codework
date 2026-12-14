<?php

declare(strict_types=1);

function connect(string $host, int $port, bool $tls): string
{
    $scheme = $tls ? 'https' : 'http';
    return "{$scheme}://{$host}:{$port}";
}

echo connect(tls: true, port: 443, host: 'example.com') . PHP_EOL;
