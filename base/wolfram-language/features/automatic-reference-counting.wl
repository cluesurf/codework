(* Module Temporary symbols are reclaimed deterministically when their refcount hits zero *)
$HistoryLength = 0;

createTrackedBuffer[label_String] := Module[{handle},
  handle["label"] = label;
  handle
];

log = {};
first = createTrackedBuffer["alpha"];
bufferName = SymbolName[first];
second = first;

Clear[first];
If[!NameQ[bufferName], AppendTo[log, "deinit:alpha"]];
Print[{second["label"], log}]; (* {"alpha", {}} *)

Clear[second];
If[!NameQ[bufferName], AppendTo[log, "deinit:alpha"]];
Print[{NameQ[bufferName], log}]; (* {False, {"deinit:alpha"}} *)
