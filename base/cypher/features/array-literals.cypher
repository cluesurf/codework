WITH [2, 3, 5, 7, 11] AS primes
RETURN size(primes) AS length,
       primes[0] AS first,
       primes[-1] AS last;
