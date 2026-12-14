fun manhattan { x, y } =
  Int.abs x + Int.abs y

val first = manhattan { x = ~3, y = 4 }
val second = manhattan { x = 0, y = 5 }

val () =
  print (Int.toString first ^ ", " ^ Int.toString second ^ "\n")
