module ArrayLiterals

import List;

tuple[int, int, int] primeBounds() {
    list[int] primes = [2, 3, 5, 7, 11];
    return <size(primes), primes[0], primes[-1]>;
}
