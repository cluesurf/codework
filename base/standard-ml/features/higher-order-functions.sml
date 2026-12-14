fun applyTwice (f, value) = f (f value)

val added = applyTwice (fn x => x + 3, 4)
val doubled = applyTwice (fn x => x * 2, 3)

val () =
  print (Int.toString added ^ ", " ^ Int.toString doubled ^ "\n")
