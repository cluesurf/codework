module demo.JitWarmup

function sumStep = |n| {
  var total = 0_L
  for (var i = 1, i <= n, i = i + 1) {
    total = total + i
  }
  return total
}

function main = |args| {
  var result = 0_L
  for (var round = 0, round < 20, round = round + 1) {
    result = sumStep(100000)
  }
  println(result)
}
