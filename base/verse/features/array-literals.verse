InspectPrimes() : tuple(int, int, int) =
    Primes : []int = array{2, 3, 5, 7, 11}
    First := Primes[0] or 0
    Last := Primes[Primes.Length - 1] or 0
    (Primes.Length, First, Last)
