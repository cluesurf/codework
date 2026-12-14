[classifyScore(score:integer) : string ->
  if (score = 100) "perfect"
  else if (score % (80 .. 99)) "strong"
  else if (score % (60 .. 79)) "passing"
  else "retry"]
