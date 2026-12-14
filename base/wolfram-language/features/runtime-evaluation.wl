(* ToExpression parses and evaluates source strings dynamically at runtime *)
source = "6 * 7";

Print[ToExpression[source]];       (* 42 *)
Print[ToExpression["10 + 5 * 2"]]; (* 20 *)
