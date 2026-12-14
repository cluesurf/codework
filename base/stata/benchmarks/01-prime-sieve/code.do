mata:
mata clear

real rowvector prime_sieve_summary(real scalar limit)
{
    real colvector is_prime
    real scalar p, m, n, count, last_prime, total_sum

    if (limit < 2) {
        return((0, 0, 0))
    }

    is_prime = J(limit, 1, 1)
    is_prime[1] = 0

    p = 2
    while (p * p <= limit) {
        if (is_prime[p] == 1) {
            m = p * p
            while (m <= limit) {
                is_prime[m] = 0
                m = m + p
            }
        }
        p = p + 1
    }

    count = 0
    last_prime = 0
    total_sum = 0
    for (n = 2; n <= limit; n++) {
        if (is_prime[n] == 1) {
            count = count + 1
            last_prime = n
            total_sum = total_sum + n
        }
    }

    return((count, last_prime, total_sum))
}
end
