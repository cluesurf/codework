∇ Main ;args;idx;pos;iters;i;path;topN;rawBytes;lines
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
L2: path ← ⊃pos[1]
  topN ← 10
  →(2>⍴pos)/LRead
  topN ← ⍎⊃pos[2]
LRead: rawBytes ← ⎕FIO[26] path
  lines ← 0⍴⊂''
  i ← 0
L3: →(i≥iters)/L4
  lines ← CountWords (⊂rawBytes), (⊂topN)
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
