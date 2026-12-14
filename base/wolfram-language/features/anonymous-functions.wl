(* Function builds anonymous closures capturing surrounding values *)
makeAdder[step_] := Function[value, value + step];

addFive = makeAdder[5];
Print[addFive[7]];        (* 12 *)
Print[makeAdder[10][3]];  (* 13 *)
