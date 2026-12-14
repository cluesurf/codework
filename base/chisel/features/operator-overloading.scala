import chisel3._

case class Vec2(x: Int, y: Int) {
  def +(other: Vec2): Vec2 = Vec2(x + other.x, y + other.y)
}

val sum: Vec2 = Vec2(1, 2) + Vec2(3, 4)
