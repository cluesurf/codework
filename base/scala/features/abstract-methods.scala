abstract class Shape:
  def area(): Double
  def summary(): String = s"area=${area()}"

class Rectangle(width: Double, height: Double) extends Shape:
  def area(): Double = width * height

@main def run(): Unit =
  println(Rectangle(4.0, 5.0).summary())
  // Compile error: Shape is abstract and cannot be instantiated
  // new Shape()
