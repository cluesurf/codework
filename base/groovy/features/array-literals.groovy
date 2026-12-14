List<Integer> inspectPrimes() {
    def primes = [2, 3, 5, 7, 11]
    return [primes.size(), primes.first(), primes.last()]
}

assert inspectPrimes() == [5, 2, 11]
println inspectPrimes()
