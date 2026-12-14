# Destructure both a namespace record and a two-element list in one step
Point ← { x ⇐ 𝕨 ⋄ y ⇐ 𝕩 }

pt ← 3 Point 4
⟨x, y⟩ ← pt
⟨name, score⟩ ← ⟨"Ada", 42⟩

⟨x, y, name, score⟩   # ⟨3, 4, "Ada", 42⟩
