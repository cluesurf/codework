% MiniZinc provides the built-in `^` exponentiation operator.
int: right_grouped = 2 ^ (3 ^ 2);
int: three_to_four = 3 ^ 4;
int: negated_square = -(2 ^ 2);

constraint assert(right_grouped == 512, "expected 2 ^ (3 ^ 2) = 512");
constraint assert(three_to_four == 81, "expected 3 ^ 4 = 81");
constraint assert(negated_square == -4, "expected -(2 ^ 2) = -4");

solve satisfy;
output [
  "2 ^ (3 ^ 2) = ", show(right_grouped), "\n",
  "3 ^ 4 = ", show(three_to_four), "\n",
  "-(2 ^ 2) = ", show(negated_square), "\n"
];
