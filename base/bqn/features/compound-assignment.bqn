# Structural modified assignment updates one element while calling GetIndex once
callCounter ← 0
GetIndex ← { 𝕤
  callCounter +↩ 1
  1
}

BumpSlot ← {
  counts ← 𝕨
  idx ← 𝕩
  # Evaluate Idx once, add 5 in place to that slot, and rebind counts
  counts ((5⊸+)⌾((Idx @)⊸⊑))↩
  counts
}

updated ← ⟨10, 20⟩ BumpSlot getIndex   # ⟨10, 25⟩
⟨updated, callCounter⟩                 # ⟨⟨10, 25⟩, 1⟩
