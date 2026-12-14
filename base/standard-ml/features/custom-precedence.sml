(* Declare +++ at precedence 7, binding tighter than + at precedence 6. *)
infix 7 +++

fun a +++ b = a * b + 1

val left = 1 + 2 +++ 3
val right = 2 +++ 3 + 1

val () =
  print (Int.toString left ^ ", " ^ Int.toString right ^ "\n")
