export struct SieveResult {
    count: i64
    lastPrime: i64
    sum: i64
}

export SievePrimes(alloc: &Allocator, limit: i64): AllocError!SieveResult {
    if limit < 2 {
        return SieveResult{ count: 0, lastPrime: 0, sum: 0 }
    }

    var isPrime = try alloc.AllocSlice<u8>(limit + 1, 1)
    defer alloc.FreeSlice(isPrime)
    isPrime[0] = 0
    isPrime[1] = 0

    var p: i64 = 2
    while p * p <= limit {
        if isPrime[p] != 0 {
            var m = p * p
            while m <= limit {
                isPrime[m] = 0
                m += p
            }
        }
        p += 1
    }

    var count: i64 = 0
    var lastPrime: i64 = 0
    var sum: i64 = 0
    var i: i64 = 2
    while i <= limit {
        if isPrime[i] != 0 {
            count += 1
            lastPrime = i
            sum += i
        }
        i += 1
    }

    return SieveResult{ count: count, lastPrime: lastPrime, sum: sum }
}
