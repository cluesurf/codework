@main def run(): Unit =
  val evenSquares = for x <- 1 to 10 if x % 2 == 0 yield x * x
  println(evenSquares.toList)
