(* Operators can be redefined per structure and brought into scope cleanly. *)
structure Vec2 = struct
  datatype t = Vec2 of int * int

  infix 6 +
  fun (Vec2 (x1, y1)) + (Vec2 (x2, y2)) =
    Vec2 (Int.+ (x1, x2), Int.+ (y1, y2))

  fun toString (Vec2 (x, y)) =
    "Vec2(" ^ Int.toString x ^ ", " ^ Int.toString y ^ ")"
end

val summed =
  let
    open Vec2
  in
    Vec2 (1, 2) + Vec2 (3, 4)
  end

val () =
  print (Vec2.toString summed ^ "\n")
