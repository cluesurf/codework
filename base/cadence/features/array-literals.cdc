access(all) fun inspectPrimes(): [Int] {
    let primes: [Int] = [2, 3, 5, 7, 11]
    return [primes.length, primes[0], primes[primes.length - 1]]
}

access(all) fun main(): [Int] {
    return inspectPrimes()
}
