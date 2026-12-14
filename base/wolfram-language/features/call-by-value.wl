(* Standard functions receive evaluated values without mutating caller bindings *)
addTenLocally[amount_] := Module[{localAmount = amount},
  localAmount = localAmount + 10;
  localAmount
];

price = 50;
updated = addTenLocally[price];
Print[{updated, price}]; (* {60, 50} *)
