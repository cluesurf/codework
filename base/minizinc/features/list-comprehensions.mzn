% Array comprehensions combine a generator and a `where` filter in one expression.
array[int] of int: even_squares =
  [x * x | x in 1..10 where x mod 2 == 0];

constraint assert(even_squares == [4, 16, 36, 64, 100], "unexpected comprehension result");

solve satisfy;
output [
  "even_squares = ", show(even_squares), "\n"
];
