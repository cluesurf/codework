(* Any value identifier can be given infix fixity in Standard ML. *)
infix 4 divides

fun a divides b = b mod a = 0

val exact = 3 divides 12
val remainder = 5 divides 12

val () =
  print (Bool.toString exact ^ ", " ^ Bool.toString remainder ^ "\n")
