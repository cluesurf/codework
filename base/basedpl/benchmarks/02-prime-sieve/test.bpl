code ← •load "./code.bpl"
args ← •host "args"
parse_int ← { ⌊ₓ (0⌷(1⌷(•vfi ω))) }
limit ← { (0ₓ < ≢ω) ? parse_int (0⌷ω) ; 1000000ₓ } args
result ← code.sieve_primes limit
_ ← "-" •nput ((⍬ ⍕ result) , (•ucs 10ₓ))
