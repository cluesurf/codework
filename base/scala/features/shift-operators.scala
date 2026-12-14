@main def run(): Unit =
  val leftShift = 3 << 2
  val arithmeticRight = -16 >> 2
  val logicalRight = -16 >>> 2
  println(leftShift)
  println(arithmeticRight)
  println(logicalRight)
