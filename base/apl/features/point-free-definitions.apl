⍝ Tacit composition defines SumOfSquares without naming its array argument.
SumOfSquares ← +/ ∘ (×⍨)

r1 ← SumOfSquares 1 2 3 4   ⍝ 30
r2 ← SumOfSquares 3 4       ⍝ 25
ok ← (r1 = 30) ∧ (r2 = 25)  ⍝ 1
