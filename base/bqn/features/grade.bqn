# Compute ascending sort permutation with Grade Up (⍋) and reorder parallel arrays
scores ← ⟨30, 10, 20⟩
names  ← ⟨"C", "A", "B"⟩

order        ← ⍋ scores        # ⟨1, 2, 0⟩
sortedScores ← order ⊏ scores  # ⟨10, 20, 30⟩
sortedNames  ← order ⊏ names   # ⟨"A", "B", "C"⟩
⟨order, sortedScores, sortedNames⟩
