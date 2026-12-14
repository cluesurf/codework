module demo.ThreeClauseLoops

function sumPowersOfTwo = || {
  var total = 0
  for (var x = 1, x < 100, x = x * 2) {
    total = total + x
  }
  return total
}

function main = |args| {
  println(sumPowersOfTwo())
}
