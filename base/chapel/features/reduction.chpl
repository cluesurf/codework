const matrix: [0..1, 0..2] int = reshape([1, 2, 3, 4, 5, 6], {0..1, 0..2});

const rowSums = [r in matrix.dim(0)] + reduce matrix[r, ..];
const grandTotal = + reduce matrix;

assert(rowSums[0] == 6 && rowSums[1] == 15);
assert(grandTotal == 21);
writeln("rows=", rowSums, " total=", grandTotal);
