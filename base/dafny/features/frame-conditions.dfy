class Point {
  var x: int

  constructor(initial: int)
    ensures x == initial
  {
    x := initial;
  }
}

method SetX(p: Point, v: int)
  modifies p
  ensures p.x == v
{
  p.x := v;
}

method Main() {
  var p := new Point(1);
  var q := new Point(5);
  assert p != q;
  SetX(p, 9);
  assert p.x == 9 && q.x == 5;
  print p.x, ", ", q.x, "\n";
}
