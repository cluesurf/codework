val pioneer : string * int = ("Ada", 1843)
val first = #1 pioneer
val second = #2 pioneer

val () =
  print (first ^ ", " ^ Int.toString second ^ "\n")
