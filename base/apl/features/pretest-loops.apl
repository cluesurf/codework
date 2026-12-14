⍝ :While checks the condition before entering the loop body.
∇ steps ← Halvings n ;curr
  curr ← n
  steps ← 0
  :While curr > 1
    curr ← ⌊ curr ÷ 2
    steps +← 1
  :EndWhile
∇

r1 ← Halvings 16   ⍝ 4
r2 ← Halvings 1    ⍝ 0
