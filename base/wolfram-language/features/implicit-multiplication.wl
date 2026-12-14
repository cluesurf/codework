(* A numeric coefficient juxtaposed with a symbol parses as Times[3, x] *)
linear[x_] := 3x + 2;

Print[linear[4]]; (* 14 *)
Print[linear[0]]; (* 2 *)
