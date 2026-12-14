import numpy as np

matrix_a = np.array([[1, 2], [3, 4]])
matrix_b = np.array([[5, 6], [7, 8]])

product = np.einsum("ij,jk->ik", matrix_a, matrix_b)
trace = np.einsum("ii->", matrix_a)
print(product.tolist(), int(trace))
