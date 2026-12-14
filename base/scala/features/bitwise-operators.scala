@main def run(): Unit =
  val maskA = Integer.parseInt("1100", 2)
  val maskB = Integer.parseInt("1010", 2)
  println(maskA & maskB)
  println(maskA | maskB)
  println(maskA ^ maskB)
  println((~maskA) & 0xF)
