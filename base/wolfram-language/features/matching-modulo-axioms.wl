(* Flat and Orderless enable rewriting modulo associativity and commutativity *)
SetAttributes[bag, {Flat, Orderless, OneIdentity}];
bag[x_, x_] := x;

Print[bag[a, b, a, c, b]]; (* bag[a, b, c] *)
Print[bag[x, y, z]];       (* bag[x, y, z] *)
