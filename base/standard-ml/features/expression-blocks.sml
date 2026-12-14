val area =
  let
    val width = 6
    val height = 7
  in
    width * height
  end

(* Referencing width here is a compile-time unbound identifier error. *)
val () =
  print (Int.toString area ^ "\n")
