# Single try-catch expression using the Catch 2-modifier (⎊)
ParseDigits ← {
  "invalid integer" ! (0 < ≠𝕩) ∧ ∧´ (𝕩 ≥ '0') ∧ (𝕩 ≤ '9')
  +´ (𝕩 - '0') × 10 ⋆ ⌽ ↕ ≠𝕩
}

ParseOrDefault ← {
  fallback ← 𝕩
  ParseDigits⎊(fallback˙) 𝕨
}

⟨"42" ParseOrDefault 0, "bad" ParseOrDefault 0⟩   # ⟨42, 0⟩
