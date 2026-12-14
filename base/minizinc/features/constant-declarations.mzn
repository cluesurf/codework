% Parameter (`par`) declarations fix compile-time constants before flattening.
par int: MAX_RETRIES = 3;

function int: total_attempts(int: extra) =
  MAX_RETRIES + extra;

int: attempts = total_attempts(2);
constraint assert(attempts == 5, "expected 5 total attempts");

solve satisfy;
output [
  "MAX_RETRIES = ", show(MAX_RETRIES), "\n",
  "total_attempts(2) = ", show(attempts), "\n"
];
