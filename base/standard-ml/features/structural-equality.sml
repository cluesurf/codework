datatype node = Node of string * int list

val left = Node ("a", [1, 2])
val right = Node ("a", [1, 2])
val other = Node ("a", [1, 3])

val same = (left = right)
val different = (left = other)

val () =
  print (Bool.toString same ^ ", " ^ Bool.toString different ^ "\n")
