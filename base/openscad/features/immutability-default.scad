// OpenSCAD bindings are immutable values; new values are derived with let
base = 10;
next = base + 5;

// Controlled updates use recursive accumulation rather than in-place mutation
function count_up(step, limit) =
  step >= limit ? step : count_up(step + 1, limit);

counter = count_up(0, 2);
echo(base, next, counter); // ECHO: 10, 15, 2
