namespace Example {
    function InspectPrimes() : (Int, Int, Int) {
        let primes = [2, 3, 5, 7, 11];
        return (Length(primes), primes[0], primes[Length(primes) - 1]);
    }

    @EntryPoint()
    function Main() : (Int, Int, Int) {
        return InspectPrimes();
    }
}
