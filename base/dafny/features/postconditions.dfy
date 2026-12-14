method AbsVal(x: int) returns (result: int)
  ensures result >= 0 && (result == x || result == -x)
{
  if x < 0 {
    result := -x;
  } else {
    result := x;
  }
}

method Main() {
  var a := AbsVal(-7);
  var b := AbsVal(4);
  assert a == 7 && b == 4;
  print a, ", ", b, "\n";
}
