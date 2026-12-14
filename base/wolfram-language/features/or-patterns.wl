(* Alternatives (|) matches multiple patterns in one shared clause *)
isWeekend["Sat" | "Sun"] := True;
isWeekend[_] := False;

Print[isWeekend /@ {"Sat", "Sun", "Mon"}]; (* {True, True, False} *)
