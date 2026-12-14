(* Throw unwinds to the dynamically enclosing Catch with matching tag *)
parsePositive[text_String] := Module[{value = Quiet[ToExpression[text]]},
  If[!IntegerQ[value] || value <= 0,
    Throw["non-positive input", "ParseError"]
  ];
  value
];

safePositive[text_String] :=
  Catch[parsePositive[text], "ParseError", 0 &];

Print[safePositive["12"]]; (* 12 *)
Print[safePositive["-4"]]; (* 0 *)
