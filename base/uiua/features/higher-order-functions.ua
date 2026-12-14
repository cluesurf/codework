# Higher-order modifiers take unary function operands via ^0 and invoke them repeatedly.
ApplyTwice! ← (^0 ^0)

First ← ApplyTwice!(+3) 4
Second ← ApplyTwice!(×2) 3

⍤ "expected 10" =10 First
⍤ "expected 12" =12 Second
&p [First Second]
