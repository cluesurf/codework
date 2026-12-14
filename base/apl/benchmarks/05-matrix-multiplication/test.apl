∇ Main ;args;idx;pos;iters;i;raw;text;data;lines
  ⎕IO ← 1
  args ← ⎕ARG
  idx ← args⍳⊂'--'
  args ← (idx<⍴args)/idx↓args
  pos ← 0⍴⊂''
  iters ← 1
  i ← 1
L1: →(i>⍴args)/L2
  →(~(⊃args[i])≡'--iterations')/LPos
  →(i≥⍴args)/LNext
  iters ← 1⌈⍎⊃args[i+1]
  i ← i + 2
  →L1
LPos: pos ← pos, args[i]
LNext: i ← i + 1
  →L1
L2: raw ← ⎕FIO[26] ⊃pos[1]
  text ← ⎕UCS raw
  data ← ParseMatrices text
  lines ← 0⍴⊂''
  i ← 0
L3: →(i≥iters)/L4
  lines ← MultiplyMatrices data
  i ← i + 1
  →L3
L4: i ← 1
LPrint: →(i>⍴lines)/LOut
  ⎕ ← ⊃lines[i]
  i ← i + 1
  →LPrint
LOut:
∇

Main
)OFF
