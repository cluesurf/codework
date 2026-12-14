(* While checks its condition before entering the loop body *)
halvings[start_Integer] := Module[{current = start, steps = 0},
  While[current > 1,
    current = Quotient[current, 2];
    steps += 1;
  ];
  steps
];

Print[halvings[16]]; (* 4 *)
Print[halvings[1]];  (* 0 *)
