class Main {
    static function inspectPrimes():{length:Int, first:Int, last:Int} {
        final primes = [2, 3, 5, 7, 11];
        return {
            length: primes.length,
            first: primes[0],
            last: primes[primes.length - 1],
        };
    }

    static function main() {
        final summary = inspectPrimes();
        trace('${summary.length}, ${summary.first}, ${summary.last}');
    }
}
