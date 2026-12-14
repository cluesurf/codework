# Construct a literal array directly with BQN angle-bracket syntax
InspectPrimes ← { 𝕤
  primes ← ⟨2, 3, 5, 7, 11⟩
  ⟨≠primes, ⊑primes, ¯1 ⊑ primes⟩
}

InspectPrimes @   # ⟨5, 2, 11⟩
