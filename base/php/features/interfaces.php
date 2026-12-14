<?php

declare(strict_types=1);

interface Greeter
{
    public function greet(string $name): string;
}

final class FriendlyGreeter implements Greeter
{
    public function greet(string $name): string
    {
        return "Hello, {$name}!";
    }
}

function invokeGreeter(Greeter $greeter): string
{
    return $greeter->greet('Ada');
}

echo invokeGreeter(new FriendlyGreeter()) . PHP_EOL;
