// Authored from upstream Goose documentation awaiting maintainer execution verification.
// Sieve of Eratosthenes using a grow-only data-stack byte array.

struct SieveSummary {
    count: i64,
    last_prime: i64,
    sum: i64,
}

fn prime_sieve(limit: i64) -> SieveSummary {
    if limit < 2 {
        return SieveSummary { 0, 0, 0 };
    }

    var is_prime: u8[>..] = [];
    for i: i64 in 0..(limit + 1) {
        is_prime.push(if i < 2 { 0 as! u8 } else { 1 as! u8 });
    }

    var p: i64 = 2;
    while p * p <= limit {
        if is_prime[p] != 0 {
            var m: i64 = p * p;
            while m <= limit {
                is_prime[m] = 0 as! u8;
                m = m + p;
            }
        }
        p = p + 1;
    }

    var count: i64 = 0;
    var last_prime: i64 = 0;
    var sum: i64 = 0;
    for n: i64 in 2..(limit + 1) {
        if is_prime[n] != 0 {
            count = count + 1;
            last_prime = n;
            sum = sum + n;
        }
    }

    return SieveSummary { count, last_prime, sum };
}
