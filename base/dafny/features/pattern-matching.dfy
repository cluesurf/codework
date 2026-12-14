function ClassifyScore(score: int): string
{
  match score
  case 100 => "perfect"
  case n =>
    if 80 <= n <= 99 then "strong"
    else if 60 <= n <= 79 then "passing"
    else "retry"
}

method Main() {
  assert ClassifyScore(100) == "perfect";
  assert ClassifyScore(88) == "strong";
  assert ClassifyScore(65) == "passing";
  assert ClassifyScore(42) == "retry";
  print ClassifyScore(100), ", ", ClassifyScore(88), ", ", ClassifyScore(65), ", ", ClassifyScore(42), "\n";
}
