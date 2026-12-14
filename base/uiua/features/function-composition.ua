# Concatenating Uiua functions composes them right-to-left without glue syntax.
Increment ← |1.1 +1
Square ← |1.1 ×.
SquareAfterIncrement ← |1.1 Square Increment

Result ← SquareAfterIncrement 4
⍤ "expected (4 + 1)^2 = 25" =25 Result
&p Result
