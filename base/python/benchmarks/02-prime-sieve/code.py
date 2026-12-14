import math


def sieve_primes(limit: int) -> tuple[int, int, int]:
    if limit < 2:
        return (0, 0, 0)

    is_prime = bytearray(b"\x01") * (limit + 1)
    is_prime[0] = 0
    is_prime[1] = 0

    root = math.isqrt(limit)
    for p in range(2, root + 1):
        if is_prime[p]:
            start = p * p
            step_count = ((limit - start) // p) + 1
            is_prime[start : limit + 1 : p] = bytes(step_count)

    count = 0
    last_prime = 0
    total = 0
    for i in range(2, limit + 1):
        if is_prime[i]:
            count += 1
            last_prime = i
            total += i

    return (count, last_prime, total)
