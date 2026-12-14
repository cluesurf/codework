module PatternMatching

classifyScore : Int -> String
classifyScore 100 = "perfect"
classifyScore score =
  if score >= 80 then "strong"
  else if score >= 60 then "passing"
  else "retry"
