function bool divides(int divisor, int dividend) {
  mod(dividend, divisor) == 0
}

// Apply divides in infix position using Opa's |> pipe and _ placeholder.
isFactor = 3 |> divides(_, 12);
notFactor = 5 |> divides(_, 12);

println("{isFactor}, {notFactor}");
