(* Pattern-driven downvalues dispatch structurally across score ranges *)
classifyScore[100] := "perfect";
classifyScore[score_Integer /; 80 <= score <= 99] := "strong";
classifyScore[score_Integer /; 60 <= score <= 79] := "passing";
classifyScore[_Integer] := "retry";

Print[classifyScore /@ {100, 88, 65, 42}]; (* {"perfect", "strong", "passing", "retry"} *)
