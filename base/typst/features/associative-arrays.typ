#let lookup-updated-score(name) = {
  let scores = (ada: 95, lin: 88, sam: 91)
  scores.insert("lin", 92)
  scores.at(name)
}

#assert.eq(lookup-updated-score("lin"), 92)
#assert.eq(lookup-updated-score("ada"), 95)
