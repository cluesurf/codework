# Pretest loop using •_while_ checks n > 1 before every iteration
Halvings ← {
  Step ← { 𝕊 ⟨n, count⟩: ⟨⌊ n ÷ 2, count + 1⟩ }
  More ← { 𝕊 ⟨n, ·⟩: n > 1 }
  ⟨·, count⟩ ← Step •_while_ More ⟨𝕩, 0⟩
  count
}

⟨Halvings 16, Halvings 1⟩   # ⟨4, 0⟩
