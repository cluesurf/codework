newtype u5 = x: int | 0 <= x <= 31
newtype i12 = x: int | -2048 <= x <= 2047

method Main() {
  var a: u5 := 12;
  var b: u5 := 7;
  var sumU5: u5 := a + b;
  var c: i12 := 1000;
  var sumI12: i12 := c + c;
  // Adding (31 as u5) + (1 as u5) fails static overflow verification beyond 31;
  // bv5 performs wrapping 5-bit unsigned arithmetic where 31 + 1 == 0.
  var wrapped: bv5 := (31 as bv5) + (1 as bv5);
  assert sumU5 == 19 && sumI12 == 2000 && wrapped == 0;
  print sumU5, ", ", sumI12, ", ", wrapped, "\n";
}
