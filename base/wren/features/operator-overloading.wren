class Vec2 {
  construct new(x, y) {
    _x = x
    _y = y
  }
  x { _x }
  y { _y }
  +(other) { Vec2.new(_x + other.x, _y + other.y) }
  toString { "Vec2(%(_x), %(_y))" }
}

System.print(Vec2.new(1, 2) + Vec2.new(3, 4))
