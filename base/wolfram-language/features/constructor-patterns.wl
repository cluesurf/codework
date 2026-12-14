(* Symbolic heads act as tagged constructors matched directly in clauses *)
area[Circle[radius_]] := N[Pi * radius^2];
area[Rect[width_, height_]] := width * height;

Print[area[Rect[3, 4]]]; (* 12 *)
Print[area[Circle[2]]];  (* 12.5664 *)
