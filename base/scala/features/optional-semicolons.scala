def sumPair(a: Int, b: Int): Int =
  val left = a + 1
  val right = b + 1
  left + right

@main def run(): Unit =
  println(sumPair(3, 4))
  println(sumPair(0, 0))
