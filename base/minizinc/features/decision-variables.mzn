% Declare finite-domain decision variables and delegate assignment to the solver.
var 1..5: x;
var 1..5: y;

constraint x + y == 7;
constraint x < y;

solve satisfy;
output [
  "x = ", show(x), ", y = ", show(y), "\n"
];
