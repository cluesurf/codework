method LookupUpdatedScore(name: string) returns (score: int)
{
  var scores: map<string, int> := map["ada" := 95, "lin" := 88, "sam" := 91];
  scores := scores["lin" := 92];
  score := if name in scores then scores[name] else 0;
}

method Main() {
  var lin := LookupUpdatedScore("lin");
  var ada := LookupUpdatedScore("ada");
  assert lin == 92 && ada == 95;
  print lin, ", ", ada, "\n";
}
