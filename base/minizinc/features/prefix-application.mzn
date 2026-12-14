% MiniZinc allows built-in operators in prefix form by quoting the operator.
function int: compute_scaled(int: a, int: b, int: c) =
  '*'('+'(a, b), c);

int: first_value = compute_scaled(3, 4, 5);
int: second_value = compute_scaled(2, 6, 3);

constraint assert(first_value == 35 /\ second_value == 24, "prefix calculation failed");

solve satisfy;
output [
  "compute_scaled(3, 4, 5) = ", show(first_value), "\n",
  "compute_scaled(2, 6, 3) = ", show(second_value), "\n"
];
