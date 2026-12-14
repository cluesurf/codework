∇ s ← FormatFixed6 v ;clean;raw;idx
  ⎕IO ← 1
  clean ← v
  →((|clean)≥1E¯12)/LFmt
  clean ← 0
LFmt: raw ← (0 6 ⍕ clean)
  raw ← (raw≠' ')/raw
  idx ← (raw='¯')/⍳⍴raw
  →(0=⍴idx)/LNeg0
  raw[idx] ← '-'
LNeg0: →(~raw≡'-0.000000')/LDone
  raw ← '0.000000'
LDone: s ← raw
∇

∇ r ← ParseMatrices text ;aplText;idx;nums;n;cnt;left;right
  ⎕IO ← 1
  aplText ← text
  idx ← (aplText='-')/⍳⍴aplText
  →(0=⍴idx)/LParse
  aplText[idx] ← '¯'
LParse: nums ← ⍎aplText
  n ← nums[1]
  cnt ← n × n
  left ← (n,n) ⍴ nums[1 + ⍳cnt]
  right ← (n,n) ⍴ nums[1 + cnt + ⍳cnt]
  r ← (⊂n), (⊂left), (⊂right)
∇

∇ lines ← MultiplyMatrices data ;n;left;right;prod;tr;total;mid;c00;cmid;clast
  ⎕IO ← 1
  n ← ⊃data[1]
  left ← ⊃data[2]
  right ← ⊃data[3]
  prod ← left +.× right
  tr ← +/ 1 1 ⍉ prod
  total ← +/ , prod
  mid ← 1 + ⌊ n ÷ 2
  c00 ← prod[1;1]
  cmid ← prod[mid;mid]
  clast ← prod[n;n]
  lines ← (⊂'size ',(⍕n)), (⊂'trace ',(FormatFixed6 tr)), (⊂'sum ',(FormatFixed6 total)), (⊂'corners ',(FormatFixed6 c00),' ',(FormatFixed6 cmid),' ',(FormatFixed6 clast))
∇
