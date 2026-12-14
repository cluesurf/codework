// Point-free block diagrams compose directly with the sequential operator (:).
increment = +(1);
square = _ <: *;

incrementThenSquare = increment : square;

// Higher-order composition also combines parameterized functions
compose(f, g) = \(x).(f(g(x)));
addOne(x) = x + 1;
squareOf(x) = x * x;

// Both map 4 -> 5 -> 25
process = (4 : incrementThenSquare), compose(squareOf, addOne)(4);
