let primes = [2, 3, 5, 7, 11];
let summary = [primes.length, primes[0], primes[primes.length - 1]];

assert(summary[0] == 5);
assert(summary[1] == 2);
assert(summary[2] == 11);
