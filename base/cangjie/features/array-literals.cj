func inspectPrimes(): (Int64, Int64, Int64) {
    let primes = [2, 3, 5, 7, 11]
    return (primes.size, primes[0], primes[primes.size - 1])
}

main() {
    let summary = inspectPrimes()
    println("(${summary[0]}, ${summary[1]}, ${summary[2]})")
}
