class Rectangle(val width: Int, val height: Int):
  require(width > 0 && height > 0, "dimensions must be positive")
  val area: Int = width * height

@main def run(): Unit =
  val rect = Rectangle(3, 6)
  println(s"${rect.width}x${rect.height} area=${rect.area}")
  try Rectangle(-1, 4)
  catch case error: IllegalArgumentException => println(error.getMessage)
