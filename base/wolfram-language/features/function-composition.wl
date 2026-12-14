(* @* composes functions right-to-left into a single callable value *)
increment[x_] := x + 1;
square[x_] := x * x;

squareAfterIncrement = square @* increment;
Print[squareAfterIncrement[4]]; (* 25 *)
