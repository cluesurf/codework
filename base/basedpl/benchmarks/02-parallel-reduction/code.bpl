⍝ 02-parallel-reduction in BasedPL (workgroup-blocked tree sum reduction)

BlockReduceSum ← {
  block_size ← ⍺
  values ← ⍵
  count ← ≢ values
  count = 0ₓ : 0.0
  blocks ← ⌈ count ÷ block_size
  padded ← (blocks × block_size) ↑ values
  grid ← [blocks block_size] ρ padded
  block_sums ← +/ grid
  +/ block_sums
}
