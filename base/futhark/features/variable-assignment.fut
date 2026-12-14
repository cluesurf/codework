-- Futhark expresses sequential state updates through unique array cells and `with`.
def assignment_demo : i64 =
  let score = copy [10i64]
  let score = score with [0] = score[0] + 15
  let score = score with [0] = 40
  in score[0]

entry main : i64 =
  assignment_demo
