open class Multiplier(val factor: Int):
  def scale(value: Int): Int =
    val open = value * factor
    open

def contextualDemo(value: Int): Int =
  Multiplier(2).scale(value)

@main def run(): Unit =
  println(contextualDemo(5))
