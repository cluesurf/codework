(* Enclose and Confirm short-circuit on the first Failure without match boilerplate *)
parsePort[text_String] := Module[{port = Quiet[ToExpression[text]]},
  If[IntegerQ[port] && 0 < port <= 65535,
    port,
    Failure["InvalidPort", <|"Message" -> "invalid port", "Input" -> text|>]
  ]
];

sumPorts[first_String, second_String] := Enclose[
  Confirm[parsePort[first]] + Confirm[parsePort[second]]
];

Print[sumPorts["8000", "80"]]; (* 8080 *)
Print[sumPorts["bad", "80"]];  (* Failure["InvalidPort", <|"Message" -> "invalid port", "Input" -> "bad"|>] *)
