% sum folds along a selected axis or across all array dimensions
matrix = [1, 2, 3; 4, 5, 6];
rowSums = sum(matrix, 2);
grandTotal = sum(matrix, "all");

assert(isequal(rowSums, [6; 15]));
assert(grandTotal == 21);
