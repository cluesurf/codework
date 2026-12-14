inspectPrimes = lambda {
    primes = [2, 3, 5, 7, 11]
    [len(primes), primes[0], primes[-1]]
}

assert inspectPrimes() == [5, 2, 11]
