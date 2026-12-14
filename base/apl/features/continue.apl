⍝ :Continue jumps immediately to the next loop iteration.
∇ total ← SumPositive items ;item
  total ← 0
  :For item :In items
    :If item < 0
      :Continue
    :EndIf
    total +← item
  :EndFor
∇

r1 ← SumPositive 3 ¯1 4 ¯2 5   ⍝ 12
r2 ← SumPositive ¯5 ¯1         ⍝ 0
