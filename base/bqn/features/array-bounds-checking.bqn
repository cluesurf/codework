# Indexing checks bounds on every access and raises an error when out of range
ReadAt ← { 𝕩 ⊑ 𝕨 }
nums   ← ⟨10, 20, 30⟩

valid  ← nums ReadAt 2                                   # 30
oob    ← { 𝕤 ⋄ nums ReadAt 5 }⎊{"index out of bounds"} @ # trapped bounds error
⟨valid, oob⟩
