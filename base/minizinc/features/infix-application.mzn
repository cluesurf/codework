% Any binary function or predicate can be called infix using backticks.
function bool: divides(int: a, int: b) =
  a != 0 /\ b mod a == 0;

bool: by_three = 3 `divides` 12;
bool: by_five = 5 `divides` 12;

constraint assert(by_three /\ not by_five, "infix divides check failed");

solve satisfy;
output [
  "3 `divides` 12 = ", show(by_three), "\n",
  "5 `divides` 12 = ", show(by_five), "\n"
];
