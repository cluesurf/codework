(* Conditionals are expressions that yield values directly into bindings *)
parity[n_Integer] := With[
  {label = If[EvenQ[n], "even", "odd"]},
  label
];

Print[parity[4]]; (* "even" *)
Print[parity[7]]; (* "odd" *)
