val numbers = [1, 2, 3]
val doubled = List.map (fn x => x * 2) numbers
val total = List.foldl (fn (x, acc) => acc + x) 0 doubled

val () =
  print (Int.toString total ^ "\n")
