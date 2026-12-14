def secondValue[A, B](pair: (A, B)): B =
  val (_, second) = pair
  second

@main def run(): Unit =
  println(secondValue((10, 42)))
  println(secondValue(("skip", "keep")))
