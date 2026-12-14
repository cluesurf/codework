⍝ 05-matrix-multiplication in BasedPL

multiply_matrices ← {
  nums ← ω
  n ← ⌊ₓ (0⌷nums)
  cnt ← n × n
  a ← [n ; n] ρ (cnt ↑ (1ₓ ↓ nums))
  b ← [n ; n] ρ (cnt ↑ ((1ₓ + cnt) ↓ nums))
  c ← a +.× b
  idx ← ι n
  trace ← +/ (c.[idx idx])
  total ← +/ (,c)
  mid ← n ÷ 2ₓ
  c00 ← [0ₓ ; 0ₓ] ⌷ c
  cmid ← [mid ; mid] ⌷ c
  clast ← [(n - 1ₓ) ; (n - 1ₓ)] ⌷ c
  [n ; trace ; total ; c00 ; cmid ; clast]
}
