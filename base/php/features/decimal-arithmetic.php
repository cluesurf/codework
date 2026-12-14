<?php

declare(strict_types=1);

// Uses PHP's standard BCMath extension (ext-bcmath) for exact base-10 arithmetic.
$sum = bcadd('0.1', '0.2', 2);
$equalsThreeTenths = bccomp($sum, '0.3', 2) === 0;
$product = bcmul('19.99', '3', 2);

echo ($equalsThreeTenths ? 'true' : 'false') . PHP_EOL;
echo $product . PHP_EOL;
