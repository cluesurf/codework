# Destructure a pair in block headers and refine branches with ? guards
ComparePair ← {
  𝕊 ⟨x, y⟩: x = y ? "equal" ;
  𝕊 ⟨x, y⟩: x > y ? "greater" ;
  𝕊 ⟨x, y⟩: "less"
}

eq ← ComparePair ⟨3, 3⟩   # "equal"
gt ← ComparePair ⟨5, 2⟩   # "greater"
lt ← ComparePair ⟨1, 4⟩   # "less"
⟨eq, gt, lt⟩
