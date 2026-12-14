# Stencil (◫) slides a 3-element sum window over zero-padded neighborhoods.
PadZeros ← |1.1 ⊂0 ⊂∶0
WindowSums ← |1.1 ◫(/+) 3 PadZeros

First ← WindowSums [1 2 3 4 5]
Second ← WindowSums [10 20 30]

⍤ "expected [3 6 9 12 9]" ≍ [3 6 9 12 9] First
⍤ "expected [30 60 50]" ≍ [30 60 50] Second
&p {First Second}
