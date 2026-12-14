# BQN blocks bind positional arguments implicitly as 𝕨 (left) and 𝕩 (right)
added   ← { 𝕩 + 5 }¨ ⟨10, 20, 30⟩                # ⟨15, 25, 35⟩
product ← { 𝕨 × 𝕩 }´ ⟨2, 3, 4⟩                   # 24
pairs   ← ⟨⟨"b", 2⟩, ⟨"a", 1⟩, ⟨"c", 3⟩⟩
sorted  ← (⍋ { ⊑𝕩 }¨ pairs) ⊏ pairs              # ⟨⟨"a", 1⟩, ⟨"b", 2⟩, ⟨"c", 3⟩⟩
⟨added, product, sorted⟩
