function ParseSimple(text: string): int
{
  if text == "42" then 42 else 0
}

function ShadowDemo(): int
{
  var value := "42";
  var value := ParseSimple(value);
  var value := value * 2;
  value
}

method Main() {
  var answer := ShadowDemo();
  assert answer == 84;
  print answer, "\n";
}
