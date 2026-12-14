fun makeAdder step =
  fn value => value + step

val addFive = makeAdder 5
val first = addFive 7
val second = makeAdder 10 3

val () =
  print (Int.toString first ^ ", " ^ Int.toString second ^ "\n")
