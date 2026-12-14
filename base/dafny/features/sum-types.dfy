datatype Shape =
  | Circle(radius: real)
  | Rectangle(width: real, height: real)

function Area(shape: Shape): real
{
  match shape
  case Circle(radius) => 3.1415925 * radius * radius
  case Rectangle(width, height) => width * height
}

method Main() {
  var c := Area(Circle(2.0));
  var r := Area(Rectangle(3.0, 4.0));
  assert r == 12.0;
  print c, ", ", r, "\n";
}
