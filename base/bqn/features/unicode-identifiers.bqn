# BQN lexes accented Latin Unicode letters as identifiers alongside built-in π and 𝕩
CircleArea ← {
  rádius ← 𝕩
  pi     ← 3.14159
  área   ← pi × rádius × rádius
  área
}

r2 ← CircleArea 2   # 12.56636
r1 ← CircleArea 1   # 3.14159
exact ← π × 2 × 2   # built-in Unicode constant π
⟨r2, r1, exact⟩
