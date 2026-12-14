⍝ Drop (↓) and Take (↑) slice a contiguous middle sub-vector cleanly.
SliceSum ← {
  (items start stop) ← ⍵
  middle ← (stop - start) ↑ start ↓ items
  +/ middle
}

total ← SliceSum (10 20 30 40 50) 1 4   ⍝ 90 (20 + 30 + 40)
