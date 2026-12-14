# Define a reusable generalized inner product 2-modifier _Inner_
_Inner_ ← {
  (<˘ 𝕨) (𝔽´∘𝔾)⌜ (<˘ ⍉ 𝕩)
}

a ← 2‿2 ⥊ ⟨1, 2, 3, 4⟩
b ← 2‿2 ⥊ ⟨5, 6, 7, 8⟩
matMul ← a +_Inner_× b   # [[19, 22], [43, 50]]

c ← 2‿2 ⥊ ⟨0, 3, 2, 0⟩
d ← 2‿2 ⥊ ⟨1, 4, 5, 2⟩
minPlus ← c ⌊_Inner_+ d  # [[1, 4], [3, 2]]
⟨matMul, minPlus⟩
