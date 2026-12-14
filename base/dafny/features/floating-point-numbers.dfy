// Uses Dafny's IEEE-754 binary64 floating-point support (`fp64`).
function CircleArea(radius: fp64): fp64
{
  (3.141592653589793 as fp64) * radius * radius
}

method Main() {
  var area: fp64 := CircleArea(2.5 as fp64);
  var posInf: fp64 := (1.0 as fp64) / (0.0 as fp64);
  var nanValue: fp64 := (0.0 as fp64) / (0.0 as fp64);
  expect fp64.IsInfinite(posInf);
  expect fp64.IsNaN(nanValue);
  expect !(nanValue == nanValue);
  print area, ", ", posInf, ", ", fp64.IsNaN(nanValue), "\n";
}
