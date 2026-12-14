<?php

declare(strict_types=1);

function safeDivides(int $divisor, int $dividend): bool
{
    return $divisor !== 0 && ($dividend % $divisor === 0);
}

$probeCount = 0;
$probeSideEffect = static function () use (&$probeCount): bool {
    $probeCount += 1;
    return true;
};

$divides = safeDivides(0, 10);
$skipped = true || $probeSideEffect();

echo ($divides ? 'true' : 'false') . PHP_EOL;
echo ($skipped ? 'true' : 'false') . " (probeCount={$probeCount})" . PHP_EOL;
