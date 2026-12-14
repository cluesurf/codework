(* Module introduces mutable local variables updated with Set (=) *)
finalScore[] := Module[{score = 10},
  score = score + 15;
  score = 40;
  score
];

Print[finalScore[]]; (* 40 *)
