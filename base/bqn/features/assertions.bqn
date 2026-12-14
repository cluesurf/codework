# Assert denominator > 0 with BQN's built-in Assert primitive (!)
PositiveRatio ← {
  "denominator must be positive" ! 𝕩 > 0
  𝕨 ÷ 𝕩
}

ok   ← 10 PositiveRatio 2                             # 5
fail ← { 𝕤 ⋄ 10 PositiveRatio 0 }⎊{"assertion failed"} @
⟨ok, fail⟩
