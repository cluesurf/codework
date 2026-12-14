(* HoldAll passes raw unevaluated syntax trees into inspectExpr *)
SetAttributes[inspectExpr, HoldAll];
inspectExpr[expression_] := ToString[Unevaluated[expression], FullForm];

Print[inspectExpr[2 + 3]];        (* "Plus[2, 3]" *)
Print[inspectExpr[Divide[1, 0]]]; (* "Divide[1, 0]" without division error *)
