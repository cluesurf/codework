module demo.LineComments

# Doubles the given integer by multiplying by two
function doubleValue = |n| {
  return 2 * n # multiply input by 2
}

function main = |args| {
  println(doubleValue(7))
}
