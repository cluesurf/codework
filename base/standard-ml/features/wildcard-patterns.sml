fun middle (_, y, _) = y

val num = middle (1, 42, 9)
val text = middle ("a", "b", "c")

val () =
  print (Int.toString num ^ ", " ^ text ^ "\n")
