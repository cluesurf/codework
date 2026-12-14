# Reshape a flat vector into 2x3 and 3x2 matrices with Reshape (⥊)
flat   ← ⟨1, 2, 3, 4, 5, 6⟩
twoBy3 ← 2‿3 ⥊ flat   # [[1, 2, 3], [4, 5, 6]]
three2 ← 3‿2 ⥊ flat   # [[1, 2], [3, 4], [5, 6]]
⟨twoBy3, three2⟩
