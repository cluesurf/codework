[Integer, Integer, Integer] inspectPrimes() {
    [Integer+] primes = [2, 3, 5, 7, 11];
    return [primes.size, primes.first, primes.last];
}

shared void run() {
    value [count, first, last] = inspectPrimes();
    print("(``count``, ``first``, ``last``)");
}
