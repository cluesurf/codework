# Under (⍜) transforms a projected slice and automatically inverts the selection to rebuild the array.
IncFirstTwo ← |1.1 ⍜(↙2|+1)
DoubleEvens ← |1.1 ⍜(⊏ [0 2]|×2)

First ← IncFirstTwo [10 20 30 40]
Second ← DoubleEvens [1 2 3 4]

⍤ "expected [11 21 30 40]" ≍ [11 21 30 40] First
⍤ "expected [2 2 6 4]" ≍ [2 2 6 4] Second
&p {First Second}
