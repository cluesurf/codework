val increment: Int => Int = x => x + 1
val square: Int => Int = x => x * x
val squareAfterIncrement: Int => Int = square.compose(increment)
val incrementThenSquare: Int => Int = increment.andThen(square)

@main def run(): Unit =
  println(squareAfterIncrement(4))
  println(incrementThenSquare(4))
