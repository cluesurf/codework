<?php

// Default coercive mode (without strict_types=1) implicitly coerces scalars and Stringable objects.
final readonly class Meters implements Stringable
{
    public function __construct(public int $value) {}

    public function __toString(): string
    {
        return "{$this->value}m";
    }
}

function formatText(string $text): string
{
    return $text;
}

function walkDistance(Meters|int $distance): string
{
    $meters = $distance instanceof Meters ? $distance : new Meters($distance);
    return formatText($meters);
}

echo walkDistance(5) . PHP_EOL;
echo walkDistance(new Meters(12)) . PHP_EOL;
