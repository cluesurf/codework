⍝ Rank operator (⍤1) restricts verb application strictly to 1D row cells.
mat ← 2 2 ⍴ 1 2 3 4
offset ← 10 20

added ← mat (+⍤1) offset   ⍝ 2 2 ⍴ 11 22 13 24
reversed ← (⌽⍤1) mat       ⍝ 2 2 ⍴ 2 1 4 3
