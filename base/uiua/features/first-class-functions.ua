# Workaround: Uiua functions are not array elements, so store operation tags
# in an array and dispatch each step through switch (⨬) inside fold (∧).
AddOne ← 0
Square ← 1

ApplyOp ← |2.1 ⨬(+1|×.)
ApplyAll ← |2.1 ∧(ApplyOp)

Ops ← [AddOne Square]
Result ← ApplyAll Ops 3
⍤ "3 -> 4 -> 16" =16 Result
&p Result
