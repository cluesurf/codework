<?php

declare(strict_types=1);

// Format into canonical PER Coding Style: vendor/bin/php-cs-fixer fix --rules=@PER-CS greet.php
function greet(string $name): string
{
    return "Hello, {$name}!";
}

echo greet('Ada') . PHP_EOL;
