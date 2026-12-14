(* Enable Assert and throw a structured Failure when an assertion fails *)
On[Assert];
$AssertFunction = Function[
  heldCondition,
  Throw[Failure["AssertionFailed", <|"Condition" -> heldCondition|>], "AssertError"]
];

positiveRatio[numerator_, denominator_] := (
  Assert[denominator > 0];
  numerator / denominator
);

Print[positiveRatio[10, 2]];                       (* 5 *)
Print[Catch[positiveRatio[10, 0], "AssertError"]]; (* Failure["AssertionFailed", <|"Condition" -> HoldComplete[0 > 0]|>] *)
