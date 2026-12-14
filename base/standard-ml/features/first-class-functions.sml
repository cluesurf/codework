fun addOne x = x + 1
fun square x = x * x

fun applyAll (fns, initial) =
  List.foldl (fn (f, acc) => f acc) initial fns

val result = applyAll ([addOne, square], 3)

val () =
  print (Int.toString result ^ "\n")
