type Point2D = (real, real)

function AbsReal(x: real): real
{
  if x < 0.0 then -x else x
}

function Manhattan(p: Point2D): real
{
  AbsReal(p.0) + AbsReal(p.1)
}

method Main() {
  var plainTuple: (real, real) := (3.0, 4.0);
  var distance := Manhattan(plainTuple);
  assert distance == 7.0;
  print distance, "\n";
}
