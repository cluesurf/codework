(* Wildcard blanks (_) discard unwanted tuple slots cleanly *)
middle[{_, center_, _}] := center;

Print[middle[{1, 42, 9}]];       (* 42 *)
Print[middle[{"a", "b", "c"}]];  (* "b" *)
