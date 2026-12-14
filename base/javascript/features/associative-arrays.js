function lookupUpdatedScore(name) {
  const scores = {
    ada: 95,
    lin: 88,
    sam: 91,
  }
  scores['lin'] = 92
  return scores[name]
}

console.log(lookupUpdatedScore('lin'))
console.log(lookupUpdatedScore('ada'))
