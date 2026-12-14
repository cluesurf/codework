module demo.OptionalSemicolons

function sumPair = |a, b| {
  let left = a + 1
  let right = b + 1
  return left + right
}

function main = |args| {
  println(sumPair(4, 9))
}
