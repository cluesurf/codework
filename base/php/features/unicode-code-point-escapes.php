<?php

declare(strict_types=1);

$badge = "\u{03BB} \u{1F680}";
$scalars = array_map(
    static fn(string $character): int => mb_ord($character, 'UTF-8'),
    mb_str_split($badge, 1, 'UTF-8'),
);

echo $badge . PHP_EOL;
echo implode(', ', array_map(static fn(int $code): string => sprintf('0x%04X', $code), $scalars)) . PHP_EOL;
