// 02-prime-sieve in ManiT (balanced ternary systems language)

struct SieveResult {
    count: int,
    last_prime: int,
    total_sum: int,
}

fn sieve_primes(limit: int) -> SieveResult {
    if limit < 2 {
        return SieveResult { count: 0, last_prime: 0, total_sum: 0 };
    }

    // Store primality as balanced trits: + (prime), - (composite)
    let mut flags: [trit] = [];
    let mut idx = 0;
    while idx <= limit {
        flags.push(+);
        idx = idx + 1;
    }
    flags[0] = -;
    flags[1] = -;

    let mut factor = 2;
    while factor * factor <= limit {
        tif flags[factor] {
            + => {
                let mut multiple = factor * factor;
                while multiple <= limit {
                    flags[multiple] = -;
                    multiple = multiple + factor;
                }
            }
            0 => {}
            - => {}
        }
        factor = factor + 1;
    }

    let mut count = 0;
    let mut last_prime = 0;
    let mut total_sum = 0;
    let mut candidate = 2;
    while candidate <= limit {
        tif flags[candidate] {
            + => {
                count = count + 1;
                last_prime = candidate;
                total_sum = total_sum + candidate;
            }
            0 => {}
            - => {}
        }
        candidate = candidate + 1;
    }

    return SieveResult {
        count: count,
        last_prime: last_prime,
        total_sum: total_sum,
    };
}
