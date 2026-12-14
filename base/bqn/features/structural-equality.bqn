# Built-in Match (≡) compares nested structures deeply by value
Node ← { ⟨𝕨, 𝕩⟩ }

first  ← "a" Node ⟨1, 2⟩
second ← "a" Node ⟨1, 2⟩
other  ← "a" Node ⟨1, 3⟩

same ← first ≡ second   # 1 (true)
diff ← first ≡ other    # 0 (false)
⟨same, diff⟩
