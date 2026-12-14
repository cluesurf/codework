pub struct point
  x : int
  y : int

pub fun main()
  val Point(x, y) = Point(3, 4)
  val (name, score) = ("Ada", 42)
  println(x.show ++ ", " ++ y.show)
  println(name ++ ": " ++ score.show)
