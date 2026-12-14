% Minimize a linear objective over feasible finite-domain assignments.
var 0..10: x;
var 0..10: y;

constraint x + 2 * y >= 10;

var int: objective = 3 * x + 4 * y;
solve minimize objective;

output [
  "x = ", show(x), ", y = ", show(y), ", objective = ", show(objective), "\n"
];
