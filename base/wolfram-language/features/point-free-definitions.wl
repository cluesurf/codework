(* Operator forms compose with @* without naming the input list *)
square = #^2 &;
sumOfSquares = Total @* Map[square];

Print[sumOfSquares[{1, 2, 3, 4}]]; (* 30 *)
Print[sumOfSquares[{3, 4}]];       (* 25 *)
