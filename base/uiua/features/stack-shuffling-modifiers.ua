# Stack combinators both (∩) and dip (⊙) route arguments cleanly without local variables.
Square ← |1.1 ×.
SumSquares ← |2.1 + ∩Square
SumSquaresDip ← |2.1 + ⊙Square Square

First ← SumSquares 3 4
Second ← SumSquaresDip 5 12

⍤ "3^2 + 4^2 should be 25" =25 First
⍤ "5^2 + 12^2 should be 169" =169 Second
&p [First Second]
