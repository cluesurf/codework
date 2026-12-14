(* Expressions are uniform Head[args] trees manipulated with standard functions *)
form = Hold[2 + 3];
operator = Extract[form, {1, 0}];
transformed = ReplacePart[form, {1, 0} -> Times];
result = ReleaseHold[transformed];

Print[operator];    (* Plus *)
Print[transformed]; (* Hold[2 * 3] *)
Print[result];      (* 6 *)
