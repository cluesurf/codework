proc inspectPrimes(): (int, int, int) =
  let primes = [2, 3, 5, 7, 11]
  (primes.len, primes[0], primes[^1])

echo inspectPrimes()
