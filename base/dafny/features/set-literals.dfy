function UniqueTagCount(): int
{
  var tags: set<string> := {"red", "blue", "red", "green"};
  |tags|
}

method Main() {
  var count := UniqueTagCount();
  assert count == 3;
  print count, "\n";
}
