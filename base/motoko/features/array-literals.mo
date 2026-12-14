func inspectPrimes() : (Nat, Nat, Nat) {
  let primes : [Nat] = [2, 3, 5, 7, 11];
  (primes.size(), primes[0], primes[primes.size() - 1])
};

assert (inspectPrimes() == (5, 2, 11));
