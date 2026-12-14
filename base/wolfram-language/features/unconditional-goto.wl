(* Goto transfers control directly to a shared Label inside Module *)
process[firstOk_, secondOk_] := Module[{status = "ok"},
  If[!TrueQ[firstOk], status = "err1"; Goto[cleanup]];
  If[!TrueQ[secondOk], status = "err2"; Goto[cleanup]];
  Label[cleanup];
  status <> "+cleaned"
];

Print[process[True, True]];  (* "ok+cleaned" *)
Print[process[False, True]]; (* "err1+cleaned" *)
