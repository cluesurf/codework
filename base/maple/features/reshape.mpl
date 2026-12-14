# ArrayTools:-Reshape re-dimensions a flat C-order vector into 2x3 and 3x2 matrices.
flat := Array([1, 2, 3, 4, 5, 6], order = C_order):

mat_2x3 := ArrayTools:-Reshape(flat, [2, 3]):
mat_3x2 := ArrayTools:-Reshape(flat, [3, 2]):

print(mat_2x3); # [[1, 2, 3], [4, 5, 6]]
print(mat_3x2); # [[1, 2], [3, 4], [5, 6]]
