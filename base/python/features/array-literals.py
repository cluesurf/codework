def inspect_primes() -> tuple[int, int, int]:
    primes = [2, 3, 5, 7, 11]
    return (len(primes), primes[0], primes[-1])


print(inspect_primes())
