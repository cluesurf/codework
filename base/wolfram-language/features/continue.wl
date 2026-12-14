(* Continue[] jumps directly to the next iteration of Do *)
sumPositive[items_List] := Module[{total = 0},
  Do[
    If[item < 0, Continue[]];
    total += item,
    {item, items}
  ];
  total
];

Print[sumPositive[{3, -1, 4, -2, 5}]]; (* 12 *)
Print[sumPositive[{-5, -1}]];          (* 0 *)
