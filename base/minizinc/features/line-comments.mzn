% Doubles an integer parameter and returns the product.
function int: double_value(int: n) =
  2 * n; % Multiply the input by 2 before returning

int: positive_doubled = double_value(6);
int: negative_doubled = double_value(-3);

constraint assert(positive_doubled == 12 /\ negative_doubled == -6, "unexpected product");

solve satisfy;
output [
  "double_value(6) = ", show(positive_doubled), "\n",
  "double_value(-3) = ", show(negative_doubled), "\n"
];
