def applyToTen(transform: Int => Int): Int =
  transform(10)

@main def run(): Unit =
  val incremented = applyToTen(x => x + 1)
  val doubled = applyToTen(x => x * 2)
  println(incremented)
  println(doubled)
