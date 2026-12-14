(* For runs initializer, pretest condition, update clause, and body *)
sumPowersBelow[limit_Integer] := Module[{total = 0, power},
  For[power = 1, power < limit, power *= 2,
    total += power;
  ];
  total
];

Print[sumPowersBelow[100]]; (* 127 *)
Print[sumPowersBelow[10]];  (* 15 *)
