<?php

declare(strict_types=1);

function makeAdder(int $step): Closure
{
    return static function (int $value) use ($step): int {
        return $value + $step;
    };
}

$addFive = makeAdder(5);
echo $addFive(7) . PHP_EOL;
echo makeAdder(10)(3) . PHP_EOL;
