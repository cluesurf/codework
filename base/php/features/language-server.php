<?php

declare(strict_types=1);

// Intelephense or Phpactor LSP hover signature: function greet(string $name): string
// Go-to-definition jumps directly from the call site below to this declaration.
function greet(string $name): string
{
    return "Hello, {$name}!";
}

$message = greet('Ada');
echo $message . PHP_EOL;
