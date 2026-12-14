def positiveRatio(numerator: Int, denominator: Int): Int =
  assert(denominator > 0, "denominator must be positive")
  numerator / denominator

@main def run(): Unit =
  println(positiveRatio(10, 2))
  try println(positiveRatio(10, 0))
  catch case error: AssertionError => println(error.getMessage)
