# Multidimensional Arrays permute axes cleanly alongside LinearAlgebra:-Transpose for 2D.
cube := Array(1..2, 1..3, 1..2, (i, j, k) -> (i - 1) * 6 + (j - 1) * 2 + k):
permuted := Array(1..3, 1..2, 1..2, (j, i, k) -> cube[i, j, k]):

print([rtable_dims(permuted)]); # [1..3, 1..2, 1..2]
print(evalb(permuted[2, 1, 2] = cube[1, 2, 2])); # true
print(LinearAlgebra:-Transpose(Matrix([[1, 2, 3], [4, 5, 6]])));
