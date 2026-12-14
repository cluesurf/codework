# Functions are first-class values that can live inside ordinary lists
AddOne ← 1⊸+
Square ← ×˜

ApplyAll ← {
  val ← 𝕩
  { fn ← 𝕩 ⋄ val ↩ Fn val }¨ 𝕨
  val
}

ops ← ⟨AddOne, Square⟩
ops ApplyAll 3   # 3 -> 4 -> 16
