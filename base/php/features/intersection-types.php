<?php

declare(strict_types=1);

interface Named
{
    public function name(): string;
}

interface Aged
{
    public function age(): int;
}

final readonly class Person implements Named, Aged
{
    public function __construct(private string $name, private int $age) {}
    public function name(): string { return $this->name; }
    public function age(): int { return $this->age; }
}

function badge(Named&Aged $person): string
{
    return "{$person->name()} ({$person->age()})";
}

echo badge(new Person('Ada', 36)) . PHP_EOL;
