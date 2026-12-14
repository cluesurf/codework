def factorial(n: Int): BigInt =
  (1 to n).foldLeft(BigInt(1))(_ * _)

@main def run(): Unit =
  println(BigInt(2).pow(100))
  println(factorial(30))
