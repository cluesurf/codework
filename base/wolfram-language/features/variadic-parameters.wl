(* BlankNullSequence (___) collects zero or more arguments *)
sumAll[values___Integer] := Total[{values}];

Print[sumAll[1, 2, 3, 4]]; (* 10 *)
Print[sumAll[]];           (* 0 *)
