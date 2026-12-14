⍝ 03-binary-trees in BasedPL

make_tree ← {
  ω ≤ 0ₓ ? [0ₓ] ;
  [(∇ (ω - 1ₓ)) ; (∇ (ω - 1ₓ))]
}

check_tree ← {
  1ₓ = ≢ω ? 1ₓ ;
  1ₓ + (∇ (0⌷ω)) + (∇ (1⌷ω))
}

run_binary_trees ← {
  requested ← ω
  min_depth ← 4ₓ
  eff_max ← (min_depth + 2ₓ) ⌈ requested
  stretch_depth ← eff_max + 1ₓ
  tab ← •ucs 9ₓ

  stretch_check ← check_tree (make_tree stretch_depth)
  out ← [("stretch tree of depth " , (⍬ ⍕ stretch_depth) , tab , " check: " , (⍬ ⍕ stretch_check))]

  long_lived ← make_tree eff_max
  depth_count ← 1ₓ + ((eff_max - min_depth) ÷ 2ₓ)
  depths ← min_depth + (2ₓ × (ι depth_count))

  depth_line ← {
    depth ← ω
    iterations ← ⌊ₓ (2 * (eff_max - depth + min_depth))
    total ← 0ₓ₈ +/ ({ check_tree (make_tree depth) }¨ (ι iterations))
    (⍬ ⍕ iterations) , tab , " trees of depth " , (⍬ ⍕ depth) , tab , " check: " , (⍬ ⍕ total)
  }

  mid_lines ← depth_line¨ depths
  long_check ← check_tree long_lived
  last_line ← [("long lived tree of depth " , (⍬ ⍕ eff_max) , tab , " check: " , (⍬ ⍕ long_check))]
  out , mid_lines , last_line
}
