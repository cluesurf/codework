(* SubValues make structured expression instances directly callable *)
LinearScale[factor_, offset_][input_] := factor * input + offset;

scale = LinearScale[3, 2];
Print[scale[5]]; (* 17 *)
Print[scale[0]]; (* 2 *)
