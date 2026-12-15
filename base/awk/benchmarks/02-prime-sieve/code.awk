function sieve_primes(limit, result,    composite, p, m, count, last_prime, sum) {
    if (limit < 2) {
        result["count"] = 0
        result["last"] = 0
        result["sum"] = 0
        return
    }
    for (p = 2; p * p <= limit; p++) {
        if (!(p in composite)) {
            for (m = p * p; m <= limit; m += p) {
                composite[m] = 1
            }
        }
    }
    count = 0
    last_prime = 0
    sum = 0
    for (p = 2; p <= limit; p++) {
        if (!(p in composite)) {
            count++
            last_prime = p
            sum += p
        }
    }
    result["count"] = count
    result["last"] = last_prime
    result["sum"] = sum
}
