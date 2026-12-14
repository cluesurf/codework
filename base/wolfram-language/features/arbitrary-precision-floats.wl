(* N[expr, digits] evaluates arbitrary-precision software floats *)
ratio = N[1 / 7, 50];
sqrtTwo = N[Sqrt[2], 50];

Print[ratio];
Print[sqrtTwo];
Print[Precision[ratio]]; (* 50. *)
