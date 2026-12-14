case class LinearScale(factor: Int, offset: Int):
  def apply(input: Int): Int =
    factor * input + offset

@main def run(): Unit =
  val scale = LinearScale(3, 2)
  println(scale(5))
  println(scale(0))
