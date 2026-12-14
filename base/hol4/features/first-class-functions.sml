fun addOne (x : int) : int = x + 1
fun square (x : int) : int = x * x

fun applyAll (operations : ('a -> 'a) list) (initial : 'a) : 'a =
  List.foldl (fn (operation, current) => operation current) initial operations

val pipeline = [addOne, square]
val result = applyAll pipeline 3
val checked = (result = 16)
