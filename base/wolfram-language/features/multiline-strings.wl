(* Double-quoted strings span multiple lines directly without escapes *)
address = "Line 1
Line 2";

lines = StringSplit[address, "\n"];
Print[Length[lines]]; (* 2 *)
Print[lines];         (* {"Line 1", "Line 2"} *)
