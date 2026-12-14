<?php

declare(strict_types=1);

final readonly class Rectangle
{
    public int $area;

    public function __construct(
        public int $width,
        public int $height,
    ) {
        if ($width <= 0 || $height <= 0) {
            throw new InvalidArgumentException('Dimensions must be positive');
        }
        $this->area = $width * $height;
    }
}

$rectangle = new Rectangle(3, 6);
echo "{$rectangle->width}x{$rectangle->height}={$rectangle->area}" . PHP_EOL;
