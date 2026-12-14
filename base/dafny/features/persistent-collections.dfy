function DeriveVersion(items: seq<int>, extra: int): (seq<int>, seq<int>)
{
  var next := items + [extra];
  (items, next)
}

method Main() {
  var pair := DeriveVersion([1, 2, 3], 4);
  assert pair.0 == [1, 2, 3];
  assert pair.1 == [1, 2, 3, 4];
  print pair.0, " | ", pair.1, "\n";
}
