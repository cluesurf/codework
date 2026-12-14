<?php

declare(strict_types=1);

final readonly class Circle
{
    public function __construct(public float $radius) {}
}

final readonly class Rectangle
{
    public function __construct(public float $width, public float $height) {}
}

function area(Circle|Rectangle $shape): float
{
    return match (true) {
        $shape instanceof Circle => M_PI * $shape->radius * $shape->radius,
        $shape instanceof Rectangle => $shape->width * $shape->height,
    };
}

echo sprintf('%.5f', area(new Circle(2.0))) . PHP_EOL;
echo sprintf('%.1f', area(new Rectangle(3.0, 4.0))) . PHP_EOL;
