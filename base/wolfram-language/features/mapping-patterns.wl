(* KeyValuePattern matches required association keys while ignoring extra entries *)
handle[KeyValuePattern[{"type" -> "click", "x" -> x_}]] := x;
handle[_Association] := -1;

Print[handle[<|"type" -> "click", "x" -> 42, "y" -> 9, "timestamp" -> 1000|>]]; (* 42 *)
Print[handle[<|"type" -> "hover", "x" -> 10|>]];                                (* -1 *)
