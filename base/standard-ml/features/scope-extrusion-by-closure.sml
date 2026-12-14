fun makeAdder offset =
  fn value => value + offset

val addSeven = makeAdder 7
val addTen = makeAdder 10

val () =
  print (
    Int.toString (addSeven 5) ^ ", " ^
    Int.toString (addTen 5) ^ "\n"
  )
