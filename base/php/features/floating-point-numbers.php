<?php

declare(strict_types=1);

function circleArea(float $radius): float
{
    return 3.141592653589793 * $radius * $radius;
}

$infinity = fdiv(1.0, 0.0);
$notANumber = fdiv(0.0, 0.0);

echo sprintf('%.15f', circleArea(2.5)) . PHP_EOL;
echo (is_infinite($infinity) ? 'Infinity' : 'finite') . PHP_EOL;
echo (is_nan($notANumber) && $notANumber !== $notANumber ? 'true' : 'false') . PHP_EOL;
