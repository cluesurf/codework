#import "Basic";

inspect_primes :: () -> int, int, int {
    primes := int.[2, 3, 5, 7, 11];
    return primes.count, primes[0], primes[primes.count - 1];
}

main :: () {
    count, first, last := inspect_primes();
    print("(%, %, %)\n", count, first, last);
}
