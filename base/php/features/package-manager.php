<?php

declare(strict_types=1);

// composer.json: { "name": "example/hello-demo", "autoload": { "psr-4": { "Demo\\": "src/" } } }
// Resolve dependencies and build autoloader: composer install --optimize-autoloader
function greet(string $name): string
{
    return "Hello, {$name}!";
}

echo greet('hello-demo') . PHP_EOL;
