method ReadElement(items: seq<int>, index: int) returns (value: int)
{
  expect 0 <= index < |items|, "index out of bounds";
  value := items[index];
}

method Main() {
  var items := [10, 20, 30];
  var valid := ReadElement(items, 1);
  assert valid == 20;
  // Calling ReadElement(items, 5) triggers a deterministic runtime trap via expect.
  print valid, "\n";
}
