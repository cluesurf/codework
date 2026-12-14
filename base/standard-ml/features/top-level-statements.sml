(* Standard ML executes top-level declarations directly in source order. *)
val total = 6 * 7

val () =
  print (Int.toString total ^ "\n")
