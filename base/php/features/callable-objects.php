<?php

declare(strict_types=1);

final readonly class LinearScale
{
    public function __construct(
        private int $factor,
        private int $offset,
    ) {}

    public function __invoke(int $input): int
    {
        return $this->factor * $input + $this->offset;
    }
}

$scale = new LinearScale(3, 2);
echo $scale(5) . PHP_EOL;
echo $scale(0) . PHP_EOL;
