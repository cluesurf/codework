NB. Reassignment (=.) updates a local binding in sequence within an explicit verb.
update_score =: 3 : 0
  score =. 10
  score =. score + 15
  score =. 40
  score
)

final_score =: update_score ''   NB. 40
ok =: final_score = 40
