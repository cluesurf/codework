<?php

declare(strict_types=1);

// Requires amphp/amp (Fiber-backed async runtime): composer require amphp/amp
use Amp\Future;
use function Amp\async;
use function Amp\delay;

/** @return Future<string> */
function fetchGreeting(string $name): Future
{
    return async(static function () use ($name): string {
        delay(0.01);
        return "Hello, {$name}!";
    });
}

echo fetchGreeting('Ada')->await() . PHP_EOL;
