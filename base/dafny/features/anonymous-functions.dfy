function MakeAdder(step: int): int -> int
{
  (x: int) => x + step
}

method Main() {
  var addFive := MakeAdder(5);
  var first := addFive(7);
  var second := MakeAdder(10)(3);
  assert first == 12 && second == 13;
  print first, ", ", second, "\n";
}
