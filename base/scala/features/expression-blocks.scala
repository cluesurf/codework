val area: Int =
  val width = 6
  val height = 7
  width * height

// width and height are scoped locally and unbound here.
@main def run(): Unit =
  println(area)
