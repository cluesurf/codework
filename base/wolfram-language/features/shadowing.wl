(* Nested With scopes shadow an immutable binding without mutating it *)
finalValue = With[{value = "42"},
  With[{value = ToExpression[value]},
    With[{value = value * 2},
      value
    ]
  ]
];

Print[finalValue]; (* 84 *)
