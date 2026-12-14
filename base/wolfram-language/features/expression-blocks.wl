(* Module scopes local bindings and evaluates directly to its final expression *)
area = Module[{width = 6, height = 7},
  width * height
];

Print[area];          (* 42 *)
Print[ValueQ[width]]; (* False *)
