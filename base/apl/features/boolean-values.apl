⍝ APL encodes truth as 1-bit booleans (1 and 0, ⎕DR code 11) with ∧, ∨, and ~.
isReady ← 1
hasError ← 0

r1 ← isReady ∧ ~hasError    ⍝ 1
r2 ← (~isReady) ∨ hasError  ⍝ 0
r3 ← 0 ∨ (3 > 5)            ⍝ 0
isBitBool ← 11 = ⎕DR isReady   ⍝ 1
