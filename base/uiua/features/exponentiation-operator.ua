# Power (ⁿ exp base) raises base to exp; right-to-left grouping evaluates 2^(3^2) = 512.
Chained ← ⁿ (ⁿ 2 3) 2
Simple ← ⁿ 4 3
NegatedPower ← ¯ ⁿ 2 2
PowerOfNeg ← ⁿ 2 ¯2

⍤ "2^(3^2) should be 512" =512 Chained
⍤ "3^4 should be 81" =81 Simple
⍤ "-(2^2) should be ¯4" =¯4 NegatedPower
⍤ "(-2)^2 should be 4" =4 PowerOfNeg
&p [Chained Simple NegatedPower PowerOfNeg]
