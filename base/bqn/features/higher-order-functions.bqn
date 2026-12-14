# Higher-order 1-modifier applies its function operand twice to 𝕩
_ApplyTwice ← {
  𝔽 𝔽 𝕩
}

first  ← { 𝕩 + 3 } _ApplyTwice 4   # 10
second ← { 𝕩 × 2 } _ApplyTwice 3   # 12
⟨first, second⟩
