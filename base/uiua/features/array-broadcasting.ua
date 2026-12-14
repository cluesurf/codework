# Uiua broadcasts along leading axes; under transpose (⍜⍉) broadcasts a 1D row bias across rows.
Matrix ← [[1 2] [3 4]]
Bias ← [10 20]

Shifted ← ⍜⍉(+ Bias) Matrix
⍤ "expected [[11 22] [13 24]]" ≍ [[11 22] [13 24]] Shifted
&p Shifted
