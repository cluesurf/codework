∇ r ← LexLess pair ;a;b;la;lb;m;ca;cb;d
  ⎕IO ← 1
  a ← ⊃pair[1]
  b ← ⊃pair[2]
  la ← ⍴a
  lb ← ⍴b
  m ← la⌊lb
  ca ← ⎕UCS m↑a
  cb ← ⎕UCS m↑b
  d ← (ca≠cb)/⍳m
  →(0=⍴d)/LLen
  r ← ca[d[1]] < cb[d[1]]
  →0
LLen: r ← la < lb
∇

∇ lines ← CountWords rawBytes ;topN;args;bytes;up;mask;words;uniq;counts;n;i;j;tmpW;tmpC;limit;totalWords
  ⎕IO ← 1
  bytes ← ⊃rawBytes[1]
  topN ← ⊃rawBytes[2]
  up ← (bytes≥65)∧(bytes≤90)
  bytes ← bytes + 32×up
  mask ← (bytes≥97)∧(bytes≤122)
  →(0<+/mask)/LHasWords
  lines ← ,⊂'total 0 unique 0'
  →0
LHasWords: words ← mask ⊂ ⎕UCS bytes
  totalWords ← ⍴words
  uniq ← ∪words
  n ← ⍴uniq
  counts ← n⍴0
  i ← 1
LCount: →(i>n)/LSort
  counts[i] ← +/words≡¨uniq[i]
  i ← i + 1
  →LCount
LSort: i ← 1
LOuter: →(i≥n)/LEmit
  j ← i + 1
LInner: →(j>n)/LOuterNext
  →(counts[i]>counts[j])/LInnerNext
  →((counts[i]=counts[j])∧LexLess uniq[i],uniq[j])/LInnerNext
  tmpW ← uniq[i] ⋄ uniq[i] ← uniq[j] ⋄ uniq[j] ← tmpW
  tmpC ← counts[i] ⋄ counts[i] ← counts[j] ⋄ counts[j] ← tmpC
LInnerNext: j ← j + 1
  →LInner
LOuterNext: i ← i + 1
  →LOuter
LEmit: limit ← (0⌈topN)⌊n
  lines ← 0⍴⊂''
  i ← 1
LRow: →(i>limit)/LSum
  lines ← lines, ⊂(⊃uniq[i]),' ',(⍕counts[i])
  i ← i + 1
  →LRow
LSum: lines ← lines, ⊂'total ',(⍕totalWords),' unique ',(⍕n)
∇
