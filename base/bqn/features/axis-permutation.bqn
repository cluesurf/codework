# Permute multidimensional array axes with dyadic Transpose (⍉)
cube   ← 2‿3‿2 ⥊ 1 + ↕ 12
perm   ← ⟨1, 0, 2⟩ ⍉ cube    # shape ⟨3, 2, 2⟩

mat    ← 2‿3 ⥊ ⟨1, 2, 3, 4, 5, 6⟩
transp ← ⍉ mat                # [[1, 4], [2, 5], [3, 6]]
⟨≢perm, transp⟩
