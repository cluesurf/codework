⍝ Dyadic transpose (⍉) reorders axes from shape (2, 3, 2) to (3, 2, 2)
cube ← [2ₓ 3ₓ 2ₓ] ρ (1ₓ + ι 12ₓ)
permuted ← [1ₓ 0ₓ 2ₓ] ⍉ cube

•print ρ permuted              ⍝ [3 2 2]
•print [2 1 0] ⌷ permuted      ⍝ equals [1 2 0] ⌷ cube
