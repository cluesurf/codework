fun makeAdder (step : int) : int -> int =
  fn x => x + step

val addFive = makeAdder 5
val first = addFive 7
val second = makeAdder 10 3

val checked = (first = 12) andalso (second = 13)
