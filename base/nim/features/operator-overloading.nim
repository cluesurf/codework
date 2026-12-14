type
  Vec2 = object
    x, y: int

proc `+`(a, b: Vec2): Vec2 =
  Vec2(x: a.x + b.x, y: a.y + b.y)

let sum = Vec2(x: 1, y: 2) + Vec2(x: 3, y: 4)
echo sum.x, " ", sum.y
