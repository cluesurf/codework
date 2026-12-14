# 02-prime-sieve in QuantoScript (1-based list indexing)

func sieve_primes(limit) {
    if limit < 2 {
        return [0, 0, 0]
    }

    # Index k + 1 stores primality of integer k (1-based lists)
    is_prime = []
    index = 0
    while index <= limit {
        is_prime.append(true)
        index = index + 1
    }
    is_prime[1] = false
    is_prime[2] = false

    factor = 2
    while factor * factor <= limit {
        if is_prime[factor + 1] {
            multiple = factor * factor
            while multiple <= limit {
                is_prime[multiple + 1] = false
                multiple = multiple + factor
            }
        }
        factor = factor + 1
    }

    count = 0
    last_prime = 0
    total_sum = 0
    candidate = 2
    while candidate <= limit {
        if is_prime[candidate + 1] {
            count = count + 1
            last_prime = candidate
            total_sum = total_sum + candidate
        }
        candidate = candidate + 1
    }

    return [count, last_prime, total_sum]
}
