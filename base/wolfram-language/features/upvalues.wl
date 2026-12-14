(* TagSetDelayed (/:) attaches a rule for Length directly onto Vec *)
Vec /: Length[Vec[x_, y_]] := Sqrt[x^2 + y^2];

Print[Length[Vec[3, 4]]]; (* 5 *)
Print[Length[{3, 4}]];    (* 2 *)
Print[UpValues[Vec]];
