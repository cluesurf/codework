(* Greek Unicode letters are valid identifiers; curly pi avoids Protected Pi *)
circleArea[radius_] := Module[
  {ϖ = 3.14159, δ = radius * radius},
  ϖ * δ
];

Print[circleArea[2]]; (* 12.56636 *)
Print[circleArea[1]]; (* 3.14159 *)
