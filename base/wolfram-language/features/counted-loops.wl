(* Do steps an index across an inclusive numeric range with explicit stride *)
sumSquares[start_Integer, stop_Integer] := Module[{total = 0},
  Do[total += index^2, {index, start, stop, 1}];
  total
];

Print[sumSquares[1, 5]]; (* 55 *)
Print[sumSquares[1, 3]]; (* 14 *)
