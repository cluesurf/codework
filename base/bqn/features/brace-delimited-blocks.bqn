# Clamp a value inside [low, high] using explicit brace-delimited blocks
Clamp ← {
  ⟨value, low, high⟩ ← 𝕩
  {
    value < low ? low ;
    value > high ? high ;
    value
  }
}

upper ← Clamp ⟨15, 0, 10⟩   # 10
lower ← Clamp ⟨¯3, 0, 10⟩   # 0
mid   ← Clamp ⟨7, 0, 10⟩    # 7
⟨upper, lower, mid⟩
