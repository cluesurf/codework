# Automatically invert a tacit composition with the Undo 1-modifier (⁼)
CtoF ← 32⊸+∘(1.8⊸×)
FtoC ← CtoF⁼

boil   ← FtoC 212.0   # 100
freeze ← FtoC 32.0    # 0
⟨boil, freeze⟩
