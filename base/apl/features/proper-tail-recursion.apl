⍝ Dyalog APL optimizes tail-position ∇ calls in constant stack space.
SumTo ← {
  ⍺ ← 0
  ⍵ = 0 : ⍺
  (⍺ + ⍵) ∇ (⍵ - 1)
}

total ← 0 SumTo 100000   ⍝ 5000050000
