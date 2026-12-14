// Dafny restricts identifiers to ASCII letters, digits, _, ', and ?,
// while supporting full Unicode characters in comments and literals.
function CircleArea(radius: real): real
{
  var pi := 3.14159;
  var delta := radius * radius;
  pi * delta
}

method Main() {
  var areaTwo := CircleArea(2.0);
  var areaOne := CircleArea(1.0);
  assert areaTwo == 12.56636;
  assert areaOne == 3.14159;
  print "π * δ = ", areaTwo, "\n";
}
