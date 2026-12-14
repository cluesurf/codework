module variable_assignment {
  var score: int

  action init = { score' = 10 }
  action addBonus = { score' = score + 15 }
  action assignFinal = { score' = 40 }

  run assignmentTest = {
    init
      .then(addBonus)
      .then(assert(score == 25))
      .then(assignFinal)
      .then(assert(score == 40))
  }
}
