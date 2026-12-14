⍝ Dyadic ρ reshapes a flat vector into 2x3 and 3x2 matrices
flat ← [1ₓ 2ₓ 3ₓ 4ₓ 5ₓ 6ₓ]

mat_2x3 ← [2ₓ 3ₓ] ρ flat
mat_3x2 ← [3ₓ 2ₓ] ρ flat
•print [ρ mat_2x3 ρ mat_3x2]  ⍝ [[2 3] [3 2]]
