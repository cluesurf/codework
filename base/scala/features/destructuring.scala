final case class Point(x: Int, y: Int)

@main def run(): Unit =
  val Point(x, y) = Point(3, 4)
  val (name, score) = ("Ada", 42)
  println(s"$name: ($x, $y) -> $score")
