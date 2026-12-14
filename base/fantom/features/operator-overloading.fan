const class Vec2 {
  const Int x
  const Int y
  new make(Int x, Int y) { this.x = x; this.y = y }

  @Operator
  Vec2 plus(Vec2 other) {
    return Vec2(x + other.x, y + other.y)
  }

  override Str toStr() { return "Vec2($x, $y)" }
}

class OperatorOverloading {
  static Void main() {
    echo(Vec2(1, 2) + Vec2(3, 4))
  }
}
