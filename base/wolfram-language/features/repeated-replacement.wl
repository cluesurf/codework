(* ReplaceRepeated (//.) applies rewrite rules until reaching a fixed point *)
simplify[expression_] := expression //. {
  add[x_, 0] :> x,
  add[0, x_] :> x
};

Print[simplify[add[add[add[a, 0], add[0, b]], 0]]]; (* add[a, b] *)
Print[simplify[add[0, add[0, c]]]];                 (* c *)
