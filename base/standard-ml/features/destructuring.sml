datatype point = Point of int * int

val Point (x, y) = Point (3, 4)
val (name, score) = ("Ada", 42)

val () =
  print (
    "x=" ^ Int.toString x ^ " y=" ^ Int.toString y ^
    " name=" ^ name ^ " score=" ^ Int.toString score ^ "\n"
  )
