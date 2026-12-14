(* Standard ML bindings are immutable; mutable state uses explicit ref cells. *)
fun updateScore () =
  let
    val score = ref 10
    val () = score := !score + 15
    val () = score := 40
  in
    !score
  end

val () =
  print (Int.toString (updateScore ()) ^ "\n")
