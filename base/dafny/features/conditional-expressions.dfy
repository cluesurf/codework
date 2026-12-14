function Classify(temp: int): string
{
  var tier := if temp >= 30 then "hot" else if temp >= 15 then "mild" else "cold";
  tier
}

method Main() {
  assert Classify(32) == "hot";
  assert Classify(20) == "mild";
  assert Classify(5) == "cold";
  print Classify(32), ", ", Classify(20), ", ", Classify(5), "\n";
}
