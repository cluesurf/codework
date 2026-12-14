% Booleans use `not`, `/\`, and `\/` and never accept raw integers as truth values.
bool: is_ready = true;
bool: has_error = false;

bool: ready_clean = is_ready /\ not has_error;
bool: blocked = (not is_ready) \/ has_error;
bool: false_or_comparison = false \/ (3 > 5);

% Assigning `bool: invalid = 1;` is rejected at compile time.
constraint assert(ready_clean /\ not blocked /\ not false_or_comparison, "boolean logic failed");

solve satisfy;
output [
  "is_ready /\\ not has_error = ", show(ready_clean), "\n",
  "false \\/ (3 > 5) = ", show(false_or_comparison), "\n"
];
