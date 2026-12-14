LET $primes = [2, 3, 5, 7, 11];

RETURN [
  array::len($primes),
  $primes[0],
  $primes[-1],
];
