# Orient (⤸) permutes array axes according to an explicit axis order vector.
Cube ← ↯ [2 3 2] +1 ⇡12
Permuted ← ⤸ [1 0 2] Cube
Transposed ← ⤸ [1 0] [[1 2 3] [4 5 6]]

⍤ "permuted shape should be [3 2 2]" ≍ [3 2 2] △ Permuted
⍤ "2D transpose mismatch" ≍ [[1 4] [2 5] [3 6]] Transposed
&p {△ Permuted Transposed}
