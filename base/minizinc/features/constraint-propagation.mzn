% Post ordering relations and propagate the implied transitive constraint.
predicate leq(var int: x, var int: y) =
  x <= y;

var 1..5: a;
var 1..5: b;
var 1..5: c;

constraint leq(a, b);
constraint leq(b, c);
constraint (leq(a, b) /\ leq(b, c)) -> leq(a, c);
constraint a >= 2 /\ c <= 4;

solve satisfy;
output [
  "a=", show(a), " b=", show(b), " c=", show(c),
  " leq(a, c)=", show(a <= c), "\n"
];
