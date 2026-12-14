# BQN 1-modifiers apply postfix to their left operand
_Sum ← { +´ 𝕗 }
_Mul ← { 𝕗 × 𝕩 }

ComputeScaled ← {
  ⟨a, b, c⟩ ← 𝕩
  # Postfix 1-modifier _Sum reduces a‿b before _Mul multiplies by c
  a‿b _Sum _Mul c
}

first  ← ComputeScaled ⟨3, 4, 5⟩   # 35
second ← ComputeScaled ⟨2, 6, 3⟩   # 24
⟨first, second⟩
