∇ Main ;args;idx;pos;iters;i;limit;res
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
L2: limit ← 1000000
  →(0=⍴pos)/LRun
  limit ← ⍎⊃pos[1]
LRun: res ← 0 0 0
  i ← 0
L3: →(i≥iters)/L4
  res ← SievePrimes limit
  i ← i + 1
  →L3
L4: ⎕ ← (⍕res[1]),' ',(⍕res[2]),' ',(⍕res[3])
∇

Main
)OFF
