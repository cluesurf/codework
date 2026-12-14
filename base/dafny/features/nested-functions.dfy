method Hypotenuse(width: real, height: real) returns (result: real)
  requires width > 0.0 && height > 0.0
{
  var square := (v: real) => v * v;
  var sumSquares := square(width) + square(height);
  var guess := sumSquares / 2.0;
  for _ := 0 to 12
    invariant guess > 0.0
  {
    guess := (guess + sumSquares / guess) / 2.0;
  }
  result := guess;
}

method Main() {
  var h1 := Hypotenuse(3.0, 4.0);
  var h2 := Hypotenuse(5.0, 12.0);
  print h1, ", ", h2, "\n";
}
