fun inspectPrimes(): Triple<Int, Int, Int> {
    val primes = intArrayOf(2, 3, 5, 7, 11)
    return Triple(primes.size, primes.first(), primes.last())
}

println(inspectPrimes())
