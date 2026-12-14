def hypotenuse(width: Double, height: Double): Double =
  def square(value: Double): Double =
    value * value
  math.sqrt(square(width) + square(height))

@main def run(): Unit =
  println(hypotenuse(3.0, 4.0))
  println(hypotenuse(5.0, 12.0))
