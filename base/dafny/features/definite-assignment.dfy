method ClassifyScore(score: int) returns (status: string)
  ensures score >= 50 ==> status == "high"
  ensures score < 50 ==> status == "low"
{
  var label: string;
  if score >= 50 {
    label := "high";
  } else {
    label := "low";
  }
  // Omitting the else branch causes a compile-time definite-assignment error.
  status := label;
}

method Main() {
  var high := ClassifyScore(72);
  var low := ClassifyScore(30);
  assert high == "high" && low == "low";
  print high, ", ", low, "\n";
}
