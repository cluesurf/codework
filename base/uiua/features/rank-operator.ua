# Rows (≡) with fix (¤) applies operations strictly to 1D row cells without explicit loops.
Matrix ← [[1 2] [3 4]]
Offset ← [10 20]

RowSums ← ≡+ ¤Offset Matrix
RowReversed ← ≡⇌ Matrix

⍤ "expected [[11 22] [13 24]]" ≍ [[11 22] [13 24]] RowSums
⍤ "expected [[2 1] [4 3]]" ≍ [[2 1] [4 3]] RowReversed
&p {RowSums RowReversed}
