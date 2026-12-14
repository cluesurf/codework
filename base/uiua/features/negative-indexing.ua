# Negative indices count backward from the end of an array: ¯1 is last, ¯2 is second-to-last.
TailPair ← |1.1 ⊏ [¯1 ¯2]

Result ← TailPair [10 20 30 40 50]
⍤ "expected [50 40]" ≍ [50 40] Result
&p Result
