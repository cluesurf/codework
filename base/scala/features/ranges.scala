def sumEvenRange(start: Int, end: Int, step: Int): Int =
  val progression = start to end by step
  progression.sum

@main def run(): Unit =
  println(sumEvenRange(2, 10, 2))
