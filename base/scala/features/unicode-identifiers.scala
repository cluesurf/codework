def circleArea(radius: Double): Double =
  val π = 3.14159
  val δ = radius * radius
  π * δ

@main def run(): Unit =
  println(circleArea(2.0))
  println(circleArea(1.0))
