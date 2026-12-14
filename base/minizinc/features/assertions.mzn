% Built-in `assert(cond, message, value)` aborts evaluation if the precondition fails.
function int: positive_ratio(int: numerator, int: denominator) =
  assert(
    denominator > 0,
    "denominator must be positive",
    numerator div denominator
  );

int: quotient = positive_ratio(10, 2);
% Evaluating `positive_ratio(10, 0)` aborts with an assertion failure.

constraint assert(quotient == 5, "expected quotient of 5");

solve satisfy;
output [
  "positive_ratio(10, 2) = ", show(quotient), "\n"
];
