∇ node ← MakeTree depth
  →(depth>0)/LBranch
  node ← 0
  →0
LBranch: node ← (⊂MakeTree depth-1), (⊂MakeTree depth-1)
∇

∇ total ← CheckTree node
  →(0≠≡node)/LBranch
  total ← 1
  →0
LBranch: total ← 1 + (CheckTree ⊃node[1]) + (CheckTree ⊃node[2])
∇

∇ lines ← RunBinaryTrees maxDepth ;minDepth;effMax;stretchDepth;stretch;longLived;depth;count;total;i;tab
  ⎕IO ← 1
  tab ← ⎕UCS 9
  minDepth ← 4
  effMax ← (minDepth+2)⌈maxDepth
  stretchDepth ← effMax + 1
  lines ← 0⍴⊂''

  stretch ← MakeTree stretchDepth
  lines ← lines, ⊂'stretch tree of depth ',(⍕stretchDepth),tab,' check: ',(⍕CheckTree stretch)
  stretch ← 0

  longLived ← MakeTree effMax
  depth ← minDepth
LDepth: →(depth>effMax)/LDone
  count ← 2*(effMax - depth + minDepth)
  total ← 0
  i ← 0
LIter: →(i≥count)/LRow
  total ← total + CheckTree MakeTree depth
  i ← i + 1
  →LIter
LRow: lines ← lines, ⊂(⍕count),tab,' trees of depth ',(⍕depth),tab,' check: ',(⍕total)
  depth ← depth + 2
  →LDepth
LDone: lines ← lines, ⊂'long lived tree of depth ',(⍕effMax),tab,' check: ',(⍕CheckTree longLived)
∇
