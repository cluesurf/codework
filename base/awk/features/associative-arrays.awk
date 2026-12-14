function lookupUpdatedScore(name,    scores) {
  scores["ada"] = 95
  scores["lin"] = 88
  scores["sam"] = 91
  scores["lin"] = 92
  return scores[name]
}

BEGIN {
  print lookupUpdatedScore("lin")
  print lookupUpdatedScore("ada")
}
