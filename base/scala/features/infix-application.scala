extension (a: Int)
  infix def divides(b: Int): Boolean = b % a == 0

@main def run(): Unit =
  println(3 divides 12)
  println(5 divides 12)
