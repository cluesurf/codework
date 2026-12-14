# Monadic functions apply prefix from right to left without precedence ambiguity
AddPair ← +´
MulPair ← ×´

ComputeScaled ← {
  ⟨a, b, c⟩ ← 𝕩
  MulPair ⟨AddPair ⟨a, b⟩, c⟩
}

first  ← ComputeScaled ⟨3, 4, 5⟩   # 35
second ← ComputeScaled ⟨2, 6, 3⟩   # 24
⟨first, second⟩
