module demo.VariableAssignment

function computeScore = || {
  var score = 10
  score = score + 15
  score = 40
  return score
}

function main = |args| {
  println(computeScore())
}
