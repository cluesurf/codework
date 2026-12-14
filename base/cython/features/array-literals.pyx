# cython: language_level=3

cpdef tuple inspect_primes():
    cdef list primes = [2, 3, 5, 7, 11]
    return (len(primes), primes[0], primes[-1])


print(inspect_primes())
