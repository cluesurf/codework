# Stack functions return multiple outputs directly via |inputs.outputs signatures.
DivMod ← |2.2 ⊃(⌊÷∶ | ◿∶)

DivMod 17 5
⍤ "quotient should be 3" =3
⍤ "remainder should be 2" =2

Pair ← [DivMod 17 5]
⍤ "expected [3 2]" ≍ [3 2] Pair
&p Pair
