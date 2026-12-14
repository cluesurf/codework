datatype Shape =
  | Circle(radius: real)
  | Rect(width: real, height: real)

function Area(shape: Shape): real
{
  match shape
  case Circle(radius) => 3.1415925 * radius * radius
  case Rect(width, height) => width * height
}

method Main() {
  assert Area(Rect(3.0, 4.0)) == 12.0;
  print Area(Circle(2.0)), ", ", Area(Rect(3.0, 4.0)), "\n";
}
