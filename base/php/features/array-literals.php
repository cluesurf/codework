<?php

declare(strict_types=1);

/** @return array{int, int, int} */
function inspectPrimes(): array
{
    $primes = [2, 3, 5, 7, 11];
    return [count($primes), $primes[0], $primes[array_key_last($primes)]];
}

echo json_encode(inspectPrimes()) . PHP_EOL;
