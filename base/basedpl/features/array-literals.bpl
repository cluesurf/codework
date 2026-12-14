⍝ Space-grouped bracket vector literal with length, first, and last access
primes ← [2ₓ 3ₓ 5ₓ 7ₓ 11ₓ]

summary ← [(≢ primes) (0 ⌷ primes) (¯1 ⌷ primes)]
•print summary  ⍝ [5 2 11]
