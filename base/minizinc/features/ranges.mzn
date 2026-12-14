% Combine an integer range `start..stop` with a step guard inside `sum`.
function int: sum_even_range(int: start_value, int: stop_value, int: step) =
  sum(x in start_value..stop_value where (x - start_value) mod step == 0)(x);

int: total = sum_even_range(2, 10, 2);
constraint assert(total == 30, "expected 2 + 4 + 6 + 8 + 10 = 30");

solve satisfy;
output [
  "sum_even_range(2, 10, 2) = ", show(total), "\n"
];
