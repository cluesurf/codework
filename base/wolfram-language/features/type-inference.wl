(* FunctionCompile infers local binding and element types from a Typed input *)
sumDoubled = FunctionCompile[
  Function[Typed[numbers, "PackedArray"["MachineInteger", 1]],
    Module[{doubled, total = 0},
      doubled = Map[2 * # &, numbers];
      Do[total += doubled[[index]], {index, Length[doubled]}];
      total
    ]
  ]
];

Print[sumDoubled[{1, 2, 3}]]; (* 12 *)
