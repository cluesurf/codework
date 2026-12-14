# Prefix right-to-left evaluation: × + 3 4 5 computes (3 + 4) * 5.
ComputeScaled ← |3.1 × +

First ← ComputeScaled 3 4 5
Second ← ComputeScaled 2 6 3
⍤ "expected 35" =35 First
⍤ "expected 24" =24 Second
&p [First Second]
