# Assert (⍤) validates denominator > 0 before dividing and raises on failure.
PositiveRatio ← |2.1 ÷ ∶ ⊙(⍤ "denominator must be positive" >0 .)

Ok ← PositiveRatio 10 2
Caught ← ⍣(PositiveRatio 10 0 | "assertion failed")

⍤ "expected 5" =5 Ok
⍤ "zero denominator should fail assertion" ≍ "assertion failed" Caught
&p {Ok Caught}
