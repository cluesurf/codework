(* Block dynamically rebinds scale for any callee executed inside its extent *)
scale = 2;
scaled[value_] := value * scale;
withScaleTen[value_] := Block[{scale = 10}, scaled[value]];

Print[scaled[4]];       (* 8 *)
Print[withScaleTen[4]]; (* 40 *)
