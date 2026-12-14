def inspectPrimes() as (int):
    primes = (2, 3, 5, 7, 11)
    return (primes.Length, primes[0], primes[primes.Length - 1])

length, first, last = inspectPrimes()
print("($(length), $(first), $(last))")  # (5, 2, 11)
