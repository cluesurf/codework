case class Point(x: Int, y: Int)

@main def run(): Unit =
  val first = Point(3, 4)
  val second = Point(3, 4)
  val moved = first.copy(y = 9)
  println(first == second)
  println(moved)
