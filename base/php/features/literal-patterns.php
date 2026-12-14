<?php

declare(strict_types=1);

function httpLabel(int $code): string
{
    return match ($code) {
        200 => 'ok',
        404 => 'not_found',
        500 => 'server_error',
        default => 'other',
    };
}

echo httpLabel(200) . PHP_EOL;
echo httpLabel(404) . PHP_EOL;
echo httpLabel(418) . PHP_EOL;
