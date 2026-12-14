% Compile one shared MiniZinc model to distinct CP, SAT, and MIP solver backends:
%   minizinc --solver gecode multi-target-single-codebase.mzn
%   minizinc --solver chuffed multi-target-single-codebase.mzn
%   minizinc --solver highs multi-target-single-codebase.mzn
function string: greet(string: name) =
  "Hello, " ++ name ++ "!";

var 1..3: slots;
constraint slots >= 2;

solve minimize slots;
output [
  greet("Ada"), " (slots = ", show(slots), ")\n"
];
