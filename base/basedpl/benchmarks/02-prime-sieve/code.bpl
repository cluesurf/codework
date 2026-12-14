⍝ 02-prime-sieve in BasedPL

SievePrimes ← {
  limit ← ⍵
  limit < 2ₓ : [0ₓ 0ₓ 0ₓ]
  sieve ← (limit + 1ₓ) ρ 1ₓ
  sieve ← 0ₓ @ (0ₓ 1ₓ ⌷) sieve
  factor ← 2ₓ
  {
    (factor × factor) > limit : 0ₓ
    (factor ⌷ sieve) : {
      count ← 1ₓ + ⌊ (limit - factor × factor) ÷ factor
      multiples ← (factor × factor) + factor × ι count
      sieve ↩ 0ₓ @ (multiples ⌷) sieve
    } 0ₓ
    factor ↩ factor + 1ₓ
    ∇ 0ₓ
  } 0ₓ
  primes ← ⍸ sieve
  [(≢ primes) ((¯1 + ≢ primes) ⌷ primes) (+/ primes)]
}
