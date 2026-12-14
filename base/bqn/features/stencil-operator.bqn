# Slide a 3-element moving window with zero-padded edges using Windows (↕)
StencilSum ← {
  padded ← 0 ∾ 𝕩 ∾ 0
  +´˘ 3 ↕ padded
}

first  ← StencilSum ⟨1, 2, 3, 4, 5⟩   # ⟨3, 6, 9, 12, 9⟩
second ← StencilSum ⟨10, 20, 30⟩      # ⟨30, 60, 50⟩
⟨first, second⟩
