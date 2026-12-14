# Restrict a function to 1-dimensional row cells with the Rank 2-modifier (⎉)
matrix  ← 2‿2 ⥊ ⟨1, 2, 3, 4⟩
added   ← matrix +⎉1 ⟨10, 20⟩   # [[11, 22], [13, 24]]
flipped ← ⌽⎉1 matrix            # [[2, 1], [4, 3]]
⟨added, flipped⟩
