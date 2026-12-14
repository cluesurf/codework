fun secondValue (_, second) = second

val numeric = secondValue (10, 42)
val label = secondValue ("skip", "keep")

val () =
  print (Int.toString numeric ^ ", " ^ label ^ "\n")
