val rec factorial : int -> int =
  fn n =>
    if n <= 0 then 1
    else n * factorial (n - 1)

val factFive = factorial 5
val factZero = factorial 0

val checked = (factFive = 120) andalso (factZero = 1)
