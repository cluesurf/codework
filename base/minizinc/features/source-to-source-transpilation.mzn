% Transpile high-level MiniZinc (.mzn) into readable FlatZinc (.fzn) and .ozn output:
%   minizinc --compile --solver gecode source-to-source-transpilation.mzn
% Execute the emitted FlatZinc target directly with a solver runtime:
%   fzn-gecode source-to-source-transpilation.fzn
function string: greet(string: name) =
  "Hello, " ++ name ++ "!";

string: message = greet("Ada");
var 1..5: count;
constraint count == 3;

solve satisfy;
output [
  message, "\n"
];
