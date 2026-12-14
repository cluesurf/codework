def applyTwice[A](fn: A => A, value: A): A =
  fn(fn(value))

@main def run(): Unit =
  val result = applyTwice((x: Int) => x + 3, 4)
  println(result)
