(* Peano addition reduces symbolic terms to irreducible normal form *)
add[zero, y_] := y;
add[s[x_], y_] := s[add[x, y]];

Print[add[s[s[zero]], s[zero]]]; (* s[s[s[zero]]] *)
Print[add[zero, s[zero]]];       (* s[zero] *)
