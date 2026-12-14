fun increment x = x + 1
fun square x = x * x

(* Built-in composition operator o applies increment first, then square. *)
val transform = square o increment
val result = transform 4

val () =
  print (Int.toString result ^ "\n")
