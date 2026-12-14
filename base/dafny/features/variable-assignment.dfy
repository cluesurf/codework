method UpdateScore() returns (score: int)
  ensures score == 40
{
  score := 10;
  score := score + 15;
  assert score == 25;
  score := 40;
}

method Main() {
  var finalScore := UpdateScore();
  assert finalScore == 40;
  print finalScore, "\n";
}
