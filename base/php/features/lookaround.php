<?php

declare(strict_types=1);

/** @return list<string> */
function extractAmounts(string $text): array
{
    preg_match_all('/(?<=\$)\d+(?= USD)/', $text, $matches);
    return $matches[0];
}

echo json_encode(extractAmounts('price $45 USD or €30 EUR')) . PHP_EOL;
echo json_encode(extractAmounts('price $45 CAD')) . PHP_EOL;
