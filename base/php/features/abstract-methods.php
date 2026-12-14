<?php

declare(strict_types=1);

abstract class Shape
{
    abstract public function area(): float;

    public function summary(): string
    {
        return sprintf('area=%.1f', $this->area());
    }
}

final class Rectangle extends Shape
{
    public function __construct(private readonly float $width, private readonly float $height) {}

    public function area(): float
    {
        return $this->width * $this->height;
    }
}

// Instantiating Shape directly causes a fatal error.
echo (new Rectangle(4.0, 5.0))->summary() . PHP_EOL;
