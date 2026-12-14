fun multiply (a : int) (b : int) : int = a * b

val double : int -> int = multiply 2
val result : int = double 9

val checked = (result = 18)
