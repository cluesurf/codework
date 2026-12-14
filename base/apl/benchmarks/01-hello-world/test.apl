∇ Main ;args;idx;iters;i;res
  ⎕IO ← 1
  args ← ⎕ARG
  idx ← args⍳⊂'--'
  args ← (idx<⍴args)/idx↓args
  iters ← 1
  i ← 1
L1: →(i>⍴args)/L2
  →(~(⊃args[i])≡'--iterations')/LNext
  →(i≥⍴args)/LNext
  iters ← 1⌈⍎⊃args[i+1]
  i ← i + 2
  →L1
LNext: i ← i + 1
  →L1
L2: res ← ''
  i ← 0
L3: →(i≥iters)/L4
  res ← Greet
  i ← i + 1
  →L3
L4: ⎕ ← res
∇

Main
)OFF
