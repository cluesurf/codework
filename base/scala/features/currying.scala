def multiply(a: Int)(b: Int): Int =
  a * b

@main def run(): Unit =
  val double = multiply(2)
  println(double(9))
  println(multiply(2)(9))
