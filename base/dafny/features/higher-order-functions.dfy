function ApplyTwice(transform: int -> int, value: int): int
{
  transform(transform(value))
}

method Main() {
  var first := ApplyTwice(x => x + 3, 4);
  var second := ApplyTwice(x => x * 2, 3);
  assert first == 10 && second == 12;
  print first, ", ", second, "\n";
}
