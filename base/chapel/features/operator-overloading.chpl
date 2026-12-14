record Vec2 {
  var x: int;
  var y: int;
}

operator +(lhs: Vec2, rhs: Vec2): Vec2 {
  return new Vec2(lhs.x + rhs.x, lhs.y + rhs.y);
}

const sum = new Vec2(1, 2) + new Vec2(3, 4);
assert(sum.x == 4 && sum.y == 6);
writeln(sum);
