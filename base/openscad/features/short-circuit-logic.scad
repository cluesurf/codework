// && and || short-circuit so the right-hand expression is skipped when unneeded
function safe_divides(divisor, dividend) =
  divisor != 0 && (dividend % divisor == 0);

// Right operand assert(false) never executes because true || ... short-circuits
probe_skipped = true || assert(false, "probe ran") false;

echo(safe_divides(0, 10), safe_divides(5, 10), probe_skipped);
