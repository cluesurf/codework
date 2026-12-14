datatype Shape =
  | Circle(radius: real)
  | Rect(width: real, height: real)

function Area(shape: Shape): real
{
  match shape
  case Circle(r) => 3.1415 * r * r
  case Rect(w, h) => w * h
}

method Main() {
  assert Area(Rect(3.0, 4.0)) == 12.0;
  assert Area(Circle(2.0)) == 12.566;
  print Area(Rect(3.0, 4.0)), ", ", Area(Circle(2.0)), "\n";
}
