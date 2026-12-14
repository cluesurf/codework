⍝ 05-matrix-multiplication in BasedPL (inner product +.× and leading-axis reductions)

FormatFixed6 ← {
  clean ← { (| ⍵) < 1E¯12 : 0.0 ◇ ⍵ } ⍵
  neg ← clean < 0.0
  scaled ← ⌊ 0.5 + 1000000.0 × | clean
  whole ← ⌊ scaled ÷ 1000000ₓ
  frac ← 1000000ₓ | scaled
  fraw ← •fmt_int frac
  fpad ← ((0ₓ ⌈ 6ₓ - ≢ fraw) ρ "0") , fraw
  sign ← { neg ∧ (scaled > 0ₓ) : "-" ◇ "" } 0ₓ
  sign , (•fmt_int whole) , "." , fpad
}

MultiplyMatrices ← {
  size ← 0 ⌷ ⍵
  matrix_a ← [size size] ρ (1 ⌷ ⍵)
  matrix_b ← [size size] ρ (2 ⌷ ⍵)
  product ← matrix_a +.× matrix_b

  diag_indices ← ι size
  trace ← +/ { [⍵ ⍵] ⌷ product }¨ diag_indices
  total_sum ← +/ , product
  middle ← ⌊ size ÷ 2ₓ
  last ← size - 1ₓ

  [size trace total_sum ([0ₓ 0ₓ] ⌷ product) ([middle middle] ⌷ product) ([last last] ⌷ product)]
}
