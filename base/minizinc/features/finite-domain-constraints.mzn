% Prune finite domains with domain-consistent alldifferent and ordering constraints.
include "alldifferent.mzn";

var 1..3: a;
var 1..3: b;
var 1..3: c;

constraint alldifferent([a, b, c]) :: domain;
constraint a < b;
constraint b < c;

solve :: int_search([a, b, c], first_fail, indomain_min) satisfy;
output [
  "a = ", show(a), ", b = ", show(b), ", c = ", show(c), "\n"
];
