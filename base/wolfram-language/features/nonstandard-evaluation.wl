(* HoldFirst inspects the unevaluated expression text before evaluating its value *)
SetAttributes[labelExpr, HoldFirst];
labelExpr[expression_] :=
  ToString[Unevaluated[expression], InputForm] <> " = " <> ToString[expression];

Print[labelExpr[2 + 3]]; (* "2 + 3 = 5" *)
Print[labelExpr[4 * 5]]; (* "4*5 = 20" *)
