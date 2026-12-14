# Scan (\) computes inclusive cumulative reductions across a vector.
RunningSum ← \+ [3 1 4 1 5]
RunningProd ← \× [1 2 3 4]

⍤ "expected [3 4 8 9 14]" ≍ [3 4 8 9 14] RunningSum
⍤ "expected [1 2 6 24]" ≍ [1 2 6 24] RunningProd
&p {RunningSum RunningProd}
