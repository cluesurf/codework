# Point-free composition: Square maps pervasively and /+ sums with no named parameter.
Square ← |1.1 ×.
SumOfSquares ← |1.1 /+ Square

First ← SumOfSquares [1 2 3 4]
Second ← SumOfSquares [3 4]

⍤ "expected 30" =30 First
⍤ "expected 25" =25 Second
&p [First Second]
