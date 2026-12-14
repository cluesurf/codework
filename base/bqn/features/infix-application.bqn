# Every dyadic function in BQN is called directly in infix position
Divides ← {
  0 = 𝕨 | 𝕩
}

yes ← 3 Divides 12   # 1 (true)
no  ← 5 Divides 12   # 0 (false)
⟨yes, no⟩
