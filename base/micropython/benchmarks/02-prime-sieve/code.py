def sieve_primes(limit):
    if limit < 2:
        return (0, 0, 0)

    is_prime = bytearray(b"\x01") * (limit + 1)
    is_prime[0] = 0
    is_prime[1] = 0

    p = 2
    while p * p <= limit:
        if is_prime[p]:
            m = p * p
            while m <= limit:
                is_prime[m] = 0
                m += p
        p += 1

    count = 0
    last_prime = 0
    total = 0
    for n in range(2, limit + 1):
        if is_prime[n]:
            count += 1
            last_prime = n
            total += n

    return (count, last_prime, total)
