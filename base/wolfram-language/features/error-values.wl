(* Division by zero produces ComplexInfinity or Indeterminate that flows through arithmetic *)
evaluateFormula[divisor_] := Quiet[(10 / divisor) + 5];

Print[evaluateFormula[5]]; (* 7 *)
Print[evaluateFormula[0]]; (* ComplexInfinity *)
Print[Indeterminate + 5];  (* Indeterminate *)
