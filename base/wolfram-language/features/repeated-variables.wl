(* Repeating a pattern variable unifies both slots for structural equality *)
samePair[{x_, x_}] := True;
samePair[{_, _}] := False;

Print[samePair[{7, 7}]]; (* True *)
Print[samePair[{7, 8}]]; (* False *)
