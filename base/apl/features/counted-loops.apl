⍝ Bounded :For loop over an inclusive numeric range accumulates squares.
∇ total ← SumSquares bounds ;start;stop;i
  ⎕IO ← 1
  (start stop) ← bounds
  total ← 0
  :For i :In start + ¯1 + ⍳ 1 + stop - start
    total +← i × i
  :EndFor
∇

r1 ← SumSquares 1 5   ⍝ 55
r2 ← SumSquares 1 3   ⍝ 14
