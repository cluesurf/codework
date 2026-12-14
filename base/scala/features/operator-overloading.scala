final case class Vec2(x: Int, y: Int):
  def +(other: Vec2): Vec2 = Vec2(x + other.x, y + other.y)

@main def run(): Unit =
  val sum = Vec2(1, 2) + Vec2(3, 4)
  println(sum)
