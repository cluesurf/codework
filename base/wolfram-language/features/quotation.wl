(* Hold suppresses evaluation and keeps the full expression tree inspectable *)
form = Hold[1 + 2];
headSymbol = Extract[form, {1, 0}];
parts = {headSymbol, Extract[form, {1, 1}], Extract[form, {1, 2}]};

Print[form];          (* Hold[1 + 2] *)
Print[headSymbol];    (* Plus *)
Print[Length[parts]]; (* 3 *)
