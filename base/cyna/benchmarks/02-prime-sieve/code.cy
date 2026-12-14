struct SieveResult {
    count: i64;
    last_prime: i64;
    sum: i64;
}

fn sieve_primes(limit: i64): SieveResult {
    if limit < 2 {
        return SieveResult{ count: 0, last_prime: 0, sum: 0 };
    }

    var is_prime: List<u8> = List<u8>.filled(limit + 1, 1);
    is_prime[0] = 0;
    is_prime[1] = 0;

    var p: i64 = 2;
    while p * p <= limit {
        if is_prime[p] != 0 {
            var m: i64 = p * p;
            while m <= limit {
                is_prime[m] = 0;
                m = m + p;
            }
        }
        p = p + 1;
    }

    var count: i64 = 0;
    var last_prime: i64 = 0;
    var sum: i64 = 0;
    var n: i64 = 2;
    while n <= limit {
        if is_prime[n] != 0 {
            count = count + 1;
            last_prime = n;
            sum = sum + n;
        }
        n = n + 1;
    }

    return SieveResult{ count: count, last_prime: last_prime, sum: sum };
}
