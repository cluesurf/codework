⍝ :Return exits immediately upon finding the first even integer.
∇ found ← FirstEven nums ;n
  :For n :In nums
    :If 0 = 2 | n
      found ← n
      :Return
    :EndIf
  :EndFor
  found ← ¯1
∇

r1 ← FirstEven 1 3 8 10   ⍝ 8
r2 ← FirstEven 1 3 5      ⍝ ¯1
