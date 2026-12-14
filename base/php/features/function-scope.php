<?php

declare(strict_types=1);

function pickLabel(bool $flag): ?string
{
    if ($flag) {
        $label = 'ready';
    }

    return $label ?? null;
}

echo (pickLabel(true) ?? 'null') . PHP_EOL;
echo (pickLabel(false) ?? 'null') . PHP_EOL;
