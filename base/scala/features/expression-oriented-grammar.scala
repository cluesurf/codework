def parity(n: Int): String =
  val label = if n % 2 == 0 then "even" else "odd"
  label

@main def run(): Unit =
  println(parity(4))
  println(parity(7))
