fun addFive (cell : int ref) =
  cell := !cell + 5

val total = ref 10
val () = addFive total

val () =
  print (Int.toString (!total) ^ "\n")
