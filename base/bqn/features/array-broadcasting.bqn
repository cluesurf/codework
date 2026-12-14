# Broadcast a 1D row bias across every row of a 2x2 matrix with Rank 1 (+⎉1)
matrix ← 2‿2 ⥊ ⟨1, 2, 3, 4⟩
bias   ← ⟨10, 20⟩

# Broadcast bias across each 1D row of matrix without explicit loops
shifted ← matrix +⎉1 bias   # [[11, 22], [13, 24]]
shifted
