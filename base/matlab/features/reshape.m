% reshape reinterprets elements by shape; transposing matches row-major order
flat = [1, 2, 3, 4, 5, 6];
grid2x3 = reshape(flat, [3, 2]).';
grid3x2 = reshape(flat, [2, 3]).';

assert(isequal(grid2x3, [1, 2, 3; 4, 5, 6]));
assert(isequal(grid3x2, [1, 2; 3, 4; 5, 6]));
