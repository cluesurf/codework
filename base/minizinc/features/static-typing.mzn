% Parameter and return types are verified statically prior to flattening.
function int: line_total(int: unit_price, int: quantity) =
  unit_price * quantity;

int: total = line_total(15, 3);
% Passing `line_total("15", 3)` fails static type checking before solving.

constraint assert(total == 45, "expected line total of 45");

solve satisfy;
output [
  "line_total(15, 3) = ", show(total), "\n"
];
