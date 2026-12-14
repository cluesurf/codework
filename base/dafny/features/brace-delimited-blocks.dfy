method Clamp(value: int, low: int, high: int) returns (result: int)
  requires low <= high
  ensures low <= result <= high
{
  if value < low {
    result := low;
  } else if value > high {
    result := high;
  } else {
    result := value;
  }
}

method Main() {
  var a := Clamp(15, 0, 10);
  var b := Clamp(-3, 0, 10);
  var c := Clamp(7, 0, 10);
  assert a == 10 && b == 0 && c == 7;
  print a, ", ", b, ", ", c, "\n";
}
