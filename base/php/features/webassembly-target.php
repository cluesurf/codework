<?php

declare(strict_types=1);

// Run inside a WebAssembly PHP runtime (for example @php-wasm/node or php-cgi-wasm)
// to execute PHP functions from a portable .wasm module.
function add(int $left, int $right): int
{
    return $left + $right;
}

echo add(20, 22) . PHP_EOL;
