method Summarize() returns (total: int)
  ensures total == 44
{
  var count := 42;
  var scores := [1.5, 2.5];
  total := count + |scores|;
}

method Main() {
  var summary := Summarize();
  assert summary == 44;
  print summary, "\n";
}
