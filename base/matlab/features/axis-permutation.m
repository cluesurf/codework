% permute reorders 1-based tensor axes ([2, 1, 3] swaps the first two axes)
cube = reshape(1:12, [2, 3, 2]);
swapped = permute(cube, [2, 1, 3]);
assert(isequal(size(swapped), [3, 2, 2]));
assert(swapped(2, 1, 2) == cube(1, 2, 2));

matrix = [1, 2, 3; 4, 5, 6];
transposed = permute(matrix, [2, 1]);
assert(isequal(transposed, [1, 4; 2, 5; 3, 6]));
