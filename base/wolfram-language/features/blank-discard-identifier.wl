(* Blank (_) matches and discards an element without binding a name *)
secondValue[{_, second_}] := second;

Print[secondValue[{10, 42}]];          (* 42 *)
Print[secondValue[{"skip", "keep"}]];  (* "keep" *)
