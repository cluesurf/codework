<?php

declare(strict_types=1);

// Uses PHP's standard GMP extension (ext-gmp) for arbitrary-precision integers.
$power = gmp_pow(2, 100);
$factorial = gmp_fact(30);

echo gmp_strval($power) . PHP_EOL;
echo gmp_strval($factorial) . PHP_EOL;
