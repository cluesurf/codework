def primeSummary : Nat × Nat × Nat :=
  let primes := #[2, 3, 5, 7, 11]
  (primes.size, primes[0]!, primes[primes.size - 1]!)

#eval primeSummary -- (5, 2, 11)
