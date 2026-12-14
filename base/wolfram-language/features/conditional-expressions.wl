(* Which evaluates only the first matching branch and yields its value *)
classify[temperature_] := With[
  {tier = Which[
    temperature >= 30, "hot",
    temperature >= 15, "mild",
    True, "cold"
  ]},
  tier
];

Print[{classify[32], classify[20], classify[5]}]; (* {"hot", "mild", "cold"} *)
