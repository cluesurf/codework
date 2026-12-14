module demo.PretestLoops

function halvings = |n| {
  var current = n
  var steps = 0
  while current > 1 {
    current = current / 2
    steps = steps + 1
  }
  return steps
}

function main = |args| {
  println([halvings(1), halvings(16)])
}
