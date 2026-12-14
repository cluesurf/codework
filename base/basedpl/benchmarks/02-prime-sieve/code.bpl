⍝ 02-prime-sieve in BasedPL

sieve_primes ← {
  limit ← ω
  limit < 2ₓ ? [0ₓ ; 0ₓ ; 0ₓ] ;
  sieve ← (limit + 1ₓ) ρ 1ₓ
  sieve.[0ₓ 1ₓ] ← 0ₓ
  step ← {
    f ← ω
    (f × f) > limit ? 0ₓ ;
    0ₓ = (f ⌷ sieve) ? ∇ (f + 1ₓ) ;
    start ← f × f
    cnt ← 1ₓ + ((limit - start) ÷ f)
    mults ← start + (f × (ι cnt))
    sieve.[mults] ← 0ₓ
    ∇ (f + 1ₓ)
  }
  _ ← step 2ₓ
  primes ← ⍸ sieve
  [(≢primes) ; (((≢primes) - 1ₓ) ⌷ primes) ; (0ₓ₈ +/ primes)]
}
