# Runtime values carry their own type tags (0 = number, 1 = character) checked dynamically.
Inspect ← |1.1 ⨬(+5 | ⧻) =1 type .

NumSlot ← 10
TextSlot ← "ten"
DynamicSequence ← [Inspect NumSlot Inspect TextSlot]

⍤ "expected [15 3]" ≍ [15 3] DynamicSequence
&p DynamicSequence
