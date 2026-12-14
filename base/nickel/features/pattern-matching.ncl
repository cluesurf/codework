let classify_score : Number -> String = match {
  100 => "perfect",
  score if score >= 80 && score <= 99 => "strong",
  score if score >= 60 && score <= 79 => "passing",
  _ => "retry",
}
in
{
  perfect = classify_score 100,
  strong = classify_score 88,
  passing = classify_score 65,
  retry = classify_score 42,
}
