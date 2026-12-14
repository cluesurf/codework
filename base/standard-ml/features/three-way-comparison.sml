fun orderCode LESS = ~1
  | orderCode EQUAL = 0
  | orderCode GREATER = 1

val c1 = orderCode (Int.compare (3, 7))
val c2 = orderCode (Int.compare (5, 5))
val c3 = orderCode (Int.compare (9, 2))

val () =
  print (
    Int.toString c1 ^ ", " ^
    Int.toString c2 ^ ", " ^
    Int.toString c3 ^ "\n"
  )
