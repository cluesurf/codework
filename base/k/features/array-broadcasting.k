/ Each-left (`\:`) broadcasts the 1D row bias across every row of the 2x2 matrix.
matrix:(1 2; 3 4)
bias:10 20
shifted:matrix+\:bias   / (11 22; 13 24)
shifted
