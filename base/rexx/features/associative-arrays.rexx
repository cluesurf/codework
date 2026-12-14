/* Stem variables act as built-in string-keyed associative arrays */
scores. = 0
call set_score "ada", 95
call set_score "lin", 88
call set_score "sam", 91
call set_score "lin", 92

say lookup_score("lin")
say lookup_score("ada")
exit 0

set_score: procedure expose scores.
  parse arg student, value
  scores.student = value
  return

lookup_score: procedure expose scores.
  parse arg student
  return scores.student
