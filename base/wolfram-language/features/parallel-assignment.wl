(* Parallel list assignment evaluates the right-hand side before binding *)
swap[first_, second_] := Module[{a = first, b = second},
  {a, b} = {b, a};
  {a, b}
];

Print[swap[1, 2]]; (* {2, 1} *)
