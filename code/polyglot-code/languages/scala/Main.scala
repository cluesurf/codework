object Main {
  def fact(n: Int): Long = if (n <= 1) 1L else n * fact(n - 1)

  def main(args: Array[String]): Unit = {
    println("Hello, World! - Rayyan Anwar")
    val fibs = LazyList.iterate((0L, 1L)) { case (a, b) => (b, a + b) }.map(_._1)
    println("Fibonacci(10): " + fibs.take(10).mkString(" "))
    println(s"Factorial(5): ${fact(5)}")
  }
}
