function SecondValue<A, B>(pair: (A, B)): B
{
  var (_, second) := pair;
  second
}

method Main() {
  assert SecondValue((10, 42)) == 42;
  assert SecondValue(("skip", "keep")) == "keep";
  print SecondValue((10, 42)), ", ", SecondValue(("skip", "keep")), "\n";
}
