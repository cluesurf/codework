⍝ Tacit verb trains route the argument automatically through nested forks.
Range ← ⌈/ - ⌊/
CenteredRange ← (⌈/ - ⌊/) - (+/ ÷ ≢)

r1 ← Range 4 15 2 9   ⍝ 13
r2 ← Range 7 7 7      ⍝ 0
