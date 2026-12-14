(* Quoted strings interpret standard escape sequences *)
greeting = "Hello, \"world\"\n";

Print[StringLength[greeting]];        (* 15 *)
Print[StringEndsQ[greeting, "\n"]];   (* True *)
Print[StringContainsQ[greeting, "\""]]; (* True *)
