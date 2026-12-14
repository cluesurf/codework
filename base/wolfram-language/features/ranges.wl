(* Range[start, stop, step] constructs a stepped arithmetic progression *)
sumEvenRange[start_, stop_, step_] := Total[Range[start, stop, step]];

Print[sumEvenRange[2, 10, 2]]; (* 30 *)
