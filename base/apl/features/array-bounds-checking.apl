⍝ Out-of-bounds indexing signals INDEX ERROR (3) instead of reading memory.
ReadAt ← {
  ⎕IO ← 0
  (nums idx) ← ⍵
  nums[idx]
}

SafeRead ← {
  3 :: 'INDEX ERROR'
  ReadAt ⍵
}

r1 ← SafeRead (10 20 30) 2   ⍝ 30
r2 ← SafeRead (10 20 30) 5   ⍝ 'INDEX ERROR'
