uses gw.lang.IDimension

class Vec2 implements IDimension<Vec2, Integer> {
  var _x : int as readonly X
  var _y : int as readonly Y

  construct(x : int, y : int) {
    _x = x
    _y = y
  }

  function add(other : Vec2) : Vec2 {
    return new Vec2(_x + other.X, _y + other.Y)
  }

  override function toNumber() : Integer { return _x + _y }
  override function fromNumber(value : Integer) : Vec2 { return new Vec2(value, 0) }
  override function numberType() : Class<Integer> { return Integer }
  override function compareTo(other : Vec2) : int { return toNumber().compareTo(other.toNumber()) }
  override function toString() : String { return "Vec2(${_x}, ${_y})" }
}

print(new Vec2(1, 2) + new Vec2(3, 4))
