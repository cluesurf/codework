(* D computes exact analytical derivatives over symbolic expressions *)
polynomial = x^3 + 2 * x^2 - 5 * x + 1;

Print[Simplify[D[polynomial, x]]];  (* -5 + 4 x + 3 x^2 *)
Print[Simplify[D[Sin[x] * x, x]]];  (* x Cos[x] + Sin[x] *)
