func inspectPrimes() -> (Int, Int, Int) {
    let primes = [2, 3, 5, 7, 11]
    return (primes.count, primes[0], primes[primes.count - 1])
}

print(inspectPrimes())
