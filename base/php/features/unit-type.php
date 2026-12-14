<?php

declare(strict_types=1);

// Standalone null is PHP's single-inhabitant unit type with unique value null.
function recordPing(): null
{
    return null;
}

function verifyUnit(): bool
{
    $done = recordPing();
    return $done === null;
}

echo (verifyUnit() ? 'true' : 'false') . PHP_EOL;
