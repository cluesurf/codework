(* Machine floats evaluate IEEE arithmetic while singular divisions return symbolic values *)
circleArea[radius_] := 3.141592653589793 * radius * radius;

Print[NumberForm[circleArea[2.5], 17]]; (* 19.634954084936208 *)
Print[Quiet[1.0 / 0.0]];                (* ComplexInfinity *)
Print[Quiet[0.0 / 0.0]];                (* Indeterminate *)
