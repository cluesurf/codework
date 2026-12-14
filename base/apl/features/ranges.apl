⍝ Index generator (⍳) scaled by step builds bounded arithmetic progressions.
SumEvenRange ← {
  ⎕IO ← 0
  (start stop step) ← ⍵
  seq ← start + step × ⍳ 1 + ⌊ (stop - start) ÷ step
  +/ seq
}

total ← SumEvenRange 2 10 2   ⍝ 30 (2 + 4 + 6 + 8 + 10)
