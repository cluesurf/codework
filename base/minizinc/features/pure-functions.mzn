% MiniZinc functions are pure by construction: I/O and global mutation do not exist.
function int: square_sum(int: a, int: b) =
  a * a + b * b;

int: total = square_sum(3, 4);
constraint assert(total == 25, "expected 3*3 + 4*4 = 25");

solve satisfy;
output [
  "square_sum(3, 4) = ", show(total), "\n"
];
