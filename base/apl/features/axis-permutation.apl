⍝ Dyadic transpose (⍉) permutes arbitrary tensor axes in one expression.
⎕IO ← 0
cube ← 2 3 2 ⍴ 1 + ⍳ 12
permuted ← 1 0 2 ⍉ cube
outShape ← ⍴ permuted   ⍝ 3 2 2

mat ← 2 3 ⍴ 1 2 3 4 5 6
matT ← 1 0 ⍉ mat        ⍝ 3 2 ⍴ 1 4 2 5 3 6
