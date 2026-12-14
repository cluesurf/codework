// Every FAUST function is pure by construction: console I/O and global mutation
// do not exist anywhere in the language.
squareSum(a, b) = a * a + b * b;

// Referential transparency guarantees identical inputs always yield the same output.
// squareSum(3, 4) -> 25
process = squareSum(3, 4);
