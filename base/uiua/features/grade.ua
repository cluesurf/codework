# Rise (⍏) returns the 0-based sorting permutation to reorder multiple parallel arrays together.
Scores ← [30 10 20]
Names ← {"C" "A" "B"}

Order ← ⍏ Scores
SortedScores ← ⊏ Order Scores
SortedNames ← ⊏ Order Names

⍤ "grade order should be [1 2 0]" ≍ [1 2 0] Order
⍤ "reordered names should be A, B, C" ≍ {"A" "B" "C"} SortedNames
&p {Order SortedScores SortedNames}
