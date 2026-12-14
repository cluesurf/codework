# Elementwise +~ broadcasts a replicated row bias vector across a 2x2 matrix.
mat := Matrix([[1, 2], [3, 4]]):
bias := Matrix([[10, 20]]):

shifted := mat +~ ArrayTools:-Replicate(bias, 2, 1):
print(shifted); # Matrix([[11, 22], [13, 24]])
