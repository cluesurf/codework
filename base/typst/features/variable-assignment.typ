#let update-score() = {
  let score = 10
  score = score + 15
  score = 40
  score
}

#assert.eq(update-score(), 40)
