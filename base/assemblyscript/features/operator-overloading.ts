export class Vec2 {
  x: f64;
  y: f64;

  constructor(x: f64, y: f64) {
    this.x = x;
    this.y = y;
  }

  @operator("+")
  add(other: Vec2): Vec2 {
    return new Vec2(this.x + other.x, this.y + other.y);
  }
}

const sum = new Vec2(1.0, 2.0) + new Vec2(3.0, 4.0);
assert(sum.x == 4.0 && sum.y == 6.0);
