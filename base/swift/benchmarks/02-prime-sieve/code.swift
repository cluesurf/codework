struct SieveResult {
    let count: Int
    let lastPrime: Int
    let sum: Int64
}

func sieve(limit: Int) -> SieveResult {
    if limit < 2 {
        return SieveResult(count: 0, lastPrime: 0, sum: 0)
    }

    var isPrime = [UInt8](repeating: 1, count: limit + 1)
    isPrime[0] = 0
    isPrime[1] = 0

    var p = 2
    while p <= limit / p {
        if isPrime[p] == 1 {
            var m = p * p
            while m <= limit {
                isPrime[m] = 0
                m += p
            }
        }
        p += 1
    }

    var count = 0
    var lastPrime = 0
    var sum: Int64 = 0
    for i in 2...limit {
        if isPrime[i] == 1 {
            count += 1
            lastPrime = i
            sum += Int64(i)
        }
    }

    return SieveResult(count: count, lastPrime: lastPrime, sum: sum)
}
