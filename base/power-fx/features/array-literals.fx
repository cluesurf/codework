// Square brackets construct an ordered single-column table literal
primes = [2, 3, 5, 7, 11];

inspectPrimes = {
    length: CountRows(primes),
    first: First(primes).Value,
    last: Last(primes).Value
}; // { length: 5, first: 2, last: 11 }
