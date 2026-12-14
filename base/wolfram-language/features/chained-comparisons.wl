(* Chained comparison evaluates score once via Inequality *)
inRange[score_] := 0 < score <= 100;

Print[inRange[50]];  (* True *)
Print[inRange[0]];   (* False *)
Print[inRange[100]]; (* True *)
