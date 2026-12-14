datatype node = Node of string * int list

val left = Node ("a", [1, 2])
val right = Node ("a", [1, 2])
val other = Node ("a", [1, 3])

val sameStructure = (left = right)
val differs = (left = other)
val checked = sameStructure andalso not differs
