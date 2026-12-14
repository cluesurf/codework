PrimeStats(): (len: int, first: int, last: int) {
    primes := [2, 3, 5, 7, 11]
    return (len: primes.Len(), first: primes[0], last: primes[primes.Len() - 1])
}

export Main(sys: &System): WriteError!void {
    (len, first, last) := PrimeStats()
    try sys.Print("{len} {first} {last}\n", (len, first, last))
}
