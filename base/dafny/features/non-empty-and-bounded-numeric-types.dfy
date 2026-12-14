type Percentage = p: int | 0 <= p <= 100 witness 0

function ScaleScore(p: Percentage): Percentage
{
  p
}

method Main() {
  var score: Percentage := ScaleScore(75);
  assert score == 75;
  // ScaleScore(120) fails verification because 120 violates 0 <= p <= 100.
  print score, "\n";
}
