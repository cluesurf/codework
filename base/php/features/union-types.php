<?php

declare(strict_types=1);

function formatId(int|string $id): string
{
    return is_int($id) ? "#{$id}" : "@{$id}";
}

echo formatId(42) . PHP_EOL;
echo formatId('ada') . PHP_EOL;
