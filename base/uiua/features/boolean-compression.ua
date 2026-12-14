# Keep (▽) compresses an array in one vectorized pass aligned with a 0/1 mask.
Values ← [10 20 30 40 50]
Mask ← [1 0 1 0 1]

Kept ← ▽ Mask Values
Empty ← ▽ [0 0 0] [1 2 3]

⍤ "expected [10 30 50]" ≍ [10 30 50] Kept
⍤ "all-zero mask gives empty array" ≍ [] Empty
&p {Kept Empty}
