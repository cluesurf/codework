⍝ Monadic signum (×) of difference returns ¯1 (less), 0 (equal), or 1 (greater).
Compare ← {× ⍺ - ⍵}

r1 ← 3 Compare 7   ⍝ ¯1
r2 ← 5 Compare 5   ⍝ 0
r3 ← 9 Compare 2   ⍝ 1
