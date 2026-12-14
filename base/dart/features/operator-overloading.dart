class Vec2 {
  final int x;
  final int y;

  const Vec2(this.x, this.y);

  Vec2 operator +(Vec2 other) => Vec2(x + other.x, y + other.y);

  @override
  String toString() => 'Vec2($x, $y)';
}

void main() {
  print(const Vec2(1, 2) + const Vec2(3, 4));
}
