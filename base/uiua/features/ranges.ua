# Range (⇡) generates 0..count-1; scale and shift construct any stepped progression.
RangeCount ← |3.1 +1 ⌊ ÷ ∶ -
SteppedRange ← |3.1 + ⊃(∘ | × ⊃(⋅⋅∘ | ⇡ RangeCount))
SumEvenRange ← |3.1 /+ SteppedRange

Total ← SumEvenRange 2 10 2
⍤ "sum of 2, 4, 6, 8, 10 should be 30" =30 Total
&p Total
