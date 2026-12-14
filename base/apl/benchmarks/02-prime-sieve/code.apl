∇ r ← SievePrimes limit ;sieve;p;m;primes
  ⎕IO ← 0
  →(limit≥2)/LRun
  r ← 0 0 0
  →0
LRun: sieve ← (limit+1)⍴1
  sieve[0 1] ← 0
  p ← 2
LLoop: →((p×p)>limit)/LDone
  →(sieve[p]=0)/LNext
  m ← (p×p) + p × ⍳1 + ⌊(limit - p×p) ÷ p
  sieve[m] ← 0
LNext: p ← p + 1
  →LLoop
LDone: primes ← sieve/⍳limit+1
  r ← (⍴primes), (¯1↑primes), (+/primes)
∇
