pub struct vec2
  x : int
  y : int

pub fun (+)(a : vec2, b : vec2) : vec2
  Vec2(a.x + b.x, a.y + b.y)

pub fun main()
  val sum = Vec2(1, 2) + Vec2(3, 4)
  println("Vec2(" ++ sum.x.show ++ ", " ++ sum.y.show ++ ")")
