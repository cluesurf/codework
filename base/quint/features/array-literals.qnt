module array_literals {
  pure val primes: List[int] = [2, 3, 5, 7, 11]

  pure def inspectPrimes(): (int, int, int) =
    (primes.length(), primes[0], primes[primes.length() - 1])

  run arrayLiteralTest = assert(inspectPrimes() == (5, 2, 11))
}
