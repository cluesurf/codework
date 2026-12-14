def makeAdder(step: Int): Int => Int =
  value => value + step

@main def run(): Unit =
  val addFive = makeAdder(5)
  println(addFive(7))
