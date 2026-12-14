(* Any two-argument function can be applied in infix position with ~name~ *)
divides[divisor_, dividend_] := Mod[dividend, divisor] == 0;

Print[3 ~divides~ 12]; (* True *)
Print[5 ~divides~ 12]; (* False *)
