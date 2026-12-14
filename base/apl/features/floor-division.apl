⍝ Floor (⌊) after division rounds quotients toward negative infinity.
FloorDiv ← {⌊ ⍺ ÷ ⍵}

r1 ← 7 FloorDiv 2     ⍝ 3
r2 ← ¯7 FloorDiv 2    ⍝ ¯4 (not ¯3)
r3 ← ¯7 FloorDiv ¯2   ⍝ 3
