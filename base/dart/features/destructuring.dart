class Point {
  final int x;
  final int y;

  const Point(this.x, this.y);
}

void main() {
  const point = Point(3, 4);
  final Point(:x, :y) = point;
  final (name, score) = ('Ada', 42);
  print('x=$x y=$y name=$name score=$score');
}
