def primes : Array Nat :=
  #[2, 3, 5, 7, 11]

def inspectPrimes : Nat × Nat × Nat :=
  (primes.size, primes[0]!, primes[primes.size - 1]!)

theorem primeSummary : inspectPrimes = (5, 2, 11) :=
  rfl
