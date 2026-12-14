def circleArea(radius: Double): Double =
  3.141592653589793 * radius * radius

@main def run(): Unit =
  val infinity = 1.0 / 0.0
  val notANumber = 0.0 / 0.0
  println(circleArea(2.5))
  println(infinity)
  println(notANumber.isNaN)
  println(notANumber == notANumber)
