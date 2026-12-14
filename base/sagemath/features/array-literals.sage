def inspect_primes():
    primes = [2, 3, 5, 7, 11]
    return (len(primes), primes[0], primes[-1])


summary = inspect_primes()
assert summary == (5, 2, 11)
print(summary)
