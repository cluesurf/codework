var Grid = {1..3, 1..3};
var A: [Grid] int = 1;
var B: [Grid] int = 2;

assert(Grid.size == 9);
assert(A.domain == Grid && B.domain == Grid);

// Resizing the shared domain automatically updates both arrays.
Grid = {1..2, 1..2};
assert(A.size == 4 && B.size == 4);
writeln("size=", Grid.size, " A=", A.size, " B=", B.size);
