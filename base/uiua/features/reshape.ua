# Reshape (↯) builds a new array with the requested dimensions from flat input elements.
Flat ← [1 2 3 4 5 6]
TwoByThree ← ↯ [2 3] Flat
ThreeByTwo ← ↯ [3 2] Flat

⍤ "expected 2x3 matrix" ≍ [[1 2 3] [4 5 6]] TwoByThree
⍤ "expected 3x2 matrix" ≍ [[1 2] [3 4] [5 6]] ThreeByTwo
&p {TwoByThree ThreeByTwo}
