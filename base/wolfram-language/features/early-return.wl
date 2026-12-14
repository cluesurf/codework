(* Return exits immediately once the first even integer is encountered *)
firstEven[numbers_List] := Module[{found},
  found = Do[
    If[EvenQ[item], Return[item]],
    {item, numbers}
  ];
  If[found === Null, Return[-1]];
  found
];

Print[firstEven[{1, 3, 8, 10}]]; (* 8 *)
Print[firstEven[{1, 3, 5}]];     (* -1 *)
