(* With captures lexical bindings while Module isolates caller locals *)
With[{base = 10},
  addBase[x_] := x + base
];

callWithLocalBase[x_] := Module[{base = 100},
  addBase[x]
];

Print[callWithLocalBase[5]]; (* 15 *)
