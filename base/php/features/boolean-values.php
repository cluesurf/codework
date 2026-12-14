<?php

declare(strict_types=1);

function requireBool(bool $flag): bool
{
    return $flag;
}

$isReady = true;
$hasError = false;

echo (($isReady && !$hasError) ? 'true' : 'false') . PHP_EOL;
echo ((!$isReady || $hasError) ? 'true' : 'false') . PHP_EOL;
echo (is_bool(requireBool(true)) ? 'true' : 'false') . PHP_EOL;

try {
    requireBool(1);
} catch (TypeError) {
    echo 'strict bool rejected 1' . PHP_EOL;
}
