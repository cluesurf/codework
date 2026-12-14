<?php

declare(strict_types=1);

function greet(string $name, string $punctuation = '!'): string
{
    return "Hello, {$name}{$punctuation}";
}

echo greet('Ada') . PHP_EOL;
echo greet('Ada', '?') . PHP_EOL;
