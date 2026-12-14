% Parameter boolean /\ and \/ short-circuit once the left operand decides the result.
function bool: safe_divides(int: divisor, int: dividend) =
  divisor != 0 /\ (dividend mod divisor == 0);

bool: guarded_zero = safe_divides(0, 10);
bool: valid_divisor = safe_divides(2, 10);
bool: skipped_right = true \/ (10 div 0 == 1);

constraint assert(not guarded_zero /\ valid_divisor /\ skipped_right, "short-circuit check failed");

solve satisfy;
output [
  "safe_divides(0, 10) = ", show(guarded_zero), "\n",
  "safe_divides(2, 10) = ", show(valid_divisor), "\n",
  "true \\/ (10 div 0 == 1) = ", show(skipped_right), "\n"
];
