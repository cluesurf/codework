# Inline parenthesized functions and index macros capture step values cleanly.
MakeAdder! ← (+ ^0)

AddFive ← MakeAdder! 5
First ← AddFive 7
Second ← (MakeAdder! 10) 3

⍤ "expected 12" =12 First
⍤ "expected 13" =13 Second
&p [First Second]
