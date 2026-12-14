SievePrimes ⇐ {
  limit ← 𝕩
  limit < 2 ? ⟨0, 0, 0⟩ ;
  sieve ← (limit + 1) ⥊ 1
  sieve ↩ 0 ⌾ (0‿1⊸⊏) sieve
  p ← 2
  {
    (p × p) > limit ? @ ;
    {
      p ⊑ sieve ?
      cnt ← 1 + ⌊ (limit - p × p) ÷ p
      idxs ← (p × p) + p × ↕cnt
      sieve ↩ 0 ⌾ (idxs⊸⊏) sieve
    ; @ } @
    p ↩ p + 1
    𝕊 @
  } @
  primes ← / sieve
  ⟨≠primes, ¯1⊑primes, +´primes⟩
}
