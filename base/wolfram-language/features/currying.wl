(* SubValue definitions support direct curried application *)
multiply[first_][second_] := first * second;

double = multiply[2];
Print[double[9]]; (* 18 *)
