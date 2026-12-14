⍝ Space-separated numeric strands construct flat arrays directly in source.
InspectPrimes ← {
  primes ← 2 3 5 7 11
  (≢ primes) (⊃ primes) (⊃ ¯1 ↑ primes)
}

summary ← InspectPrimes 0   ⍝ 5 2 11
