def makeAdder(offset: Int): Int => Int =
  value => value + offset

@main def run(): Unit =
  val addSeven = makeAdder(7)
  val addTen = makeAdder(10)
  println(addSeven(5))
  println(addTen(5))
