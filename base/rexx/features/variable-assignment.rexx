/* REXX variables are mutable bindings updated with = */
say update_score()
exit 0

update_score: procedure
  score = 10
  score = score + 15
  score = 40
  return score
