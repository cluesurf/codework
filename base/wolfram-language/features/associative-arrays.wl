(* Associations index entries by arbitrary string keys *)
scores = <|"ada" -> 95, "lin" -> 88, "sam" -> 91|>;
scores["lin"] = 92;

Print[scores["lin"]]; (* 92 *)
Print[scores["ada"]]; (* 95 *)
