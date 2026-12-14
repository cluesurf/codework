(* Nested If statements execute exactly one branch for the numeric sign *)
SetAttributes[recordSign, HoldRest];
recordSign[value_?NumericQ, log_Symbol] :=
  If[value > 0,
    AppendTo[log, "pos"],
    If[value == 0,
      AppendTo[log, "zero"],
      AppendTo[log, "neg"]
    ]
  ];

entries = {};
recordSign[4, entries];
recordSign[0, entries];
recordSign[-9, entries];
Print[entries]; (* {"pos", "zero", "neg"} *)
