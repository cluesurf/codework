# Fork (⊃) feeds one input into both tines (length ⧻ and sum /+) then divides sum by length.
Avg ← |1.1 ÷ ⊃⧻/+

First ← Avg [2 4 6 8]
Second ← Avg [10 20 30]

⍤ "expected 5" =5 First
⍤ "expected 20" =20 Second
&p [First Second]
