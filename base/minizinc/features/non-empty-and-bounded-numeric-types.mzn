% Integer range types enforce inclusive bounds directly in the type signature.
type Percentage = 0..100;

function int: scale_score(Percentage: score) =
  score;

Percentage: passing = 75;
int: scaled = scale_score(passing);
% Passing `scale_score(120)` fails MiniZinc's domain check on 0..100.

constraint assert(scaled == 75, "expected scaled score of 75");

solve satisfy;
output [
  "scale_score(75) = ", show(scaled), "\n"
];
