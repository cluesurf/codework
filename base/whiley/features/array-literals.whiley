function inspectPrimes() -> (int count, int first, int last):
    int[] primes = [2, 3, 5, 7, 11]
    return |primes|, primes[0], primes[|primes| - 1]

public export method test():
    int n, int first, int last = inspectPrimes()
    assume n == 5 && first == 2 && last == 11
