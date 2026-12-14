⍝ 03-binary-trees in BasedPL (enclosed based arrays as tree nodes)

MakeTree ← {
  ⍵ ≤ 0ₓ : [0ₓ]
  [(MakeTree (⍵ - 1ₓ)) (MakeTree (⍵ - 1ₓ))]
}

CheckTree ← {
  1ₓ = ≢ ⍵ : 1ₓ
  1ₓ + (CheckTree (0 ⌷ ⍵)) + (CheckTree (1 ⌷ ⍵))
}

RunBinaryTrees ← {
  requested ← ⍵
  min_depth ← 4ₓ
  eff_max ← (min_depth + 2ₓ) ⌈ requested
  stretch_depth ← eff_max + 1ₓ

  stretch_check ← CheckTree MakeTree stretch_depth
  lines ← ["stretch tree of depth " , (•fmt_int stretch_depth) , "\t check: " , (•fmt_int stretch_check)]

  long_lived ← MakeTree eff_max
  depths ← min_depth + 2ₓ × ι (1ₓ + ⌊ (eff_max - min_depth) ÷ 2ₓ)

  {
    depth ← ⍵
    iterations ← 2ₓ * (eff_max - depth + min_depth)
    total ← +/ { CheckTree MakeTree depth }¨ ι iterations
    lines ↩ lines , [(•fmt_int iterations) , "\t trees of depth " , (•fmt_int depth) , "\t check: " , (•fmt_int total)]
  }¨ depths

  long_check ← CheckTree long_lived
  lines , ["long lived tree of depth " , (•fmt_int eff_max) , "\t check: " , (•fmt_int long_check)]
}
